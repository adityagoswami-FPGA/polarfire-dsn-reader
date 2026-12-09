`timescale 1ns/1ps

// Pure IEEE 1364-2001 regression. No vendor models or physical hardware.
// Independent DS50003177D service model: CMD04=0, RCNT18=4,
// RADRDESC20=0, REQ0c=1; USER30 before EACH RDATA2c, then busy0,
// then STATUS08. Input-mailbox writes are deliberately not accepted.
module tb_dsn_reader;
    localparam integer POLL_LIMIT = 8;
    localparam integer WAIT_LIMIT = 12;
    reg clk, resetn, start_raw;
    wire start_sync_out, busy, done, pass, fail;
    wire [127:0] dsn;
    wire [15:0] service_status;
    wire [7:0] error_code;
    wire psel, penable, pwrite;
    wire [31:0] paddr, pwdata;
    wire [31:0] prdata;
    wire pready, pslverr;

    start_sync u_sync (.clk(clk), .resetn(resetn),
        .start_in(start_raw), .start_out(start_sync_out));
    dsn_reader #(.MAX_POLLS(POLL_LIMIT),
        .MAX_APB_WAIT_CYCLES(WAIT_LIMIT)) dut (
        .clk(clk), .resetn(resetn), .start(start_sync_out),
        .busy(busy), .done(done), .pass(pass), .fail(fail),
        .dsn(dsn), .service_status(service_status), .error_code(error_code),
        .APBS_PSEL(psel), .APBS_PENABLE(penable),
        .APBS_PWRITE(pwrite), .APBS_PADDR(paddr), .APBS_PWDATA(pwdata),
        .APBS_PRDATA(prdata), .APBS_PREADY(pready), .APBS_PSLVERR(pslverr));

    // None of these words is a repeated fill or an incrementing sequence.
    reg [31:0] dsn_words [0:3];
    integer valid_delay [0:3];
    integer valid_polls [0:3];
    integer final_delay, early_words, command_error_word, never_valid_word;
    integer wait_mode, fault_transfer, stall_transfer;
    reg never_busy_clear, spurious_wait_error, release_stall;
    reg last_word_busy_clear;
    reg [31:0] status_value;

    // The model advances only on completed, error-free APB transfers.
    // Phases 0..3 are the four fixed writes; 4 is USER before data;
    // 5 is one RDATA read; 6 is final USER; 7 is STATUS; 8 is finished.
    integer phase, words_seen, final_polls, setup_count, transfer_count;
    integer wait_target, wait_seen;
    reg transfer_active, transfer_error, transfer_stall;
    reg [31:0] response_data;
    reg [31:0] saved_addr, saved_data;
    reg saved_write, previous_setup, previous_stall;
    reg [31:0] previous_addr, previous_data;
    reg previous_write;

    integer failures, cases_passed, assertions, total_setups;
    integer zero_wait_transfers, two_wait_transfers, other_wait_transfers;
    integer injected_wait_errors, actual_apb_errors, watchdog_cases;
    integer done_edges, master_done_pulses;
    reg previous_done;
    reg finished;
    reg [8*120-1:0] case_name;
    integer i, before_setups, before_done, before_master_done;
    integer guard;

    assign pready = resetn && psel && penable && transfer_active &&
        (transfer_stall ? release_stall : (wait_seen >= wait_target));
    assign prdata = response_data;
    // Also exercise PSLVERR=1 while PREADY=0. Such values MUST be ignored.
    assign pslverr = (transfer_error && pready) ||
        (spurious_wait_error && psel && penable && !pready);

    always #5 clk = !clk;

    task check;
        input condition;
        input [8*160-1:0] message;
        begin
            assertions = assertions + 1;
            if (condition !== 1'b1) begin
                failures = failures + 1;
                $display("FAIL at %0t scenario=%0s: %0s", $time,
                    case_name, message);
                $display("  phase=%0d words=%0d setups=%0d transfers=%0d addr=%08h write=%b data=%08h ready=%b",
                    phase, words_seen, setup_count, transfer_count,
                    paddr, pwrite, pwdata, pready);
                $display("  busy=%b done=%b pass=%b fail=%b error=%02h status=%04h dsn=%032h",
                    busy, done, pass, fail, error_code, service_status, dsn);
                // run.do inspects failures/finished and returns a failing exit
                // code. $finish is standard Verilog; no $fatal extension.
                $finish;
            end
        end
    endtask

    function [127:0] assembled;
        input integer count;
        integer n;
        begin
            assembled = 128'b0;
            for (n = 0; n < count; n = n + 1)
                assembled[n*32 +: 32] = dsn_words[n];
        end
    endfunction

    function integer selected_wait;
        input integer number;
        begin
            case (wait_mode)
                0: selected_wait = 0;
                1: selected_wait = 2;
                2: case (number % 5)
                    0: selected_wait = 0;
                    1: selected_wait = 1;
                    2: selected_wait = 2;
                    3: selected_wait = 5;
                    4: selected_wait = 10;
                endcase
                3: selected_wait = WAIT_LIMIT - 1;
                default: selected_wait = 0;
            endcase
        end
    endfunction

    // Monitor and slave share an edge, but all slave INPUTS to the DUT
    // change with nonblocking assignments, after its sampling edge.
    always @(posedge clk) begin
        if (!resetn) begin
            phase = 0;
            words_seen = 0;
            final_polls = 0;
            setup_count = 0;
            transfer_count = 0;
            for (i = 0; i < 4; i = i + 1) valid_polls[i] = 0;
            transfer_active <= 0;
            transfer_error <= 0;
            transfer_stall <= 0;
            response_data <= 0;
            wait_seen <= 0;
            wait_target <= 0;
            previous_setup = 0;
            previous_stall = 0;
            saved_addr = 0;
            saved_data = 0;
            saved_write = 0;
            previous_addr = 0;
            previous_data = 0;
            previous_write = 0;
        end else begin
            check(!(penable && !psel), "PENABLE asserted without PSEL");
            if (previous_stall) begin
                check(psel && penable, "APB ACCESS illegally cancelled while PREADY was low");
                check(paddr === previous_addr && pwrite === previous_write &&
                    pwdata === previous_data, "APB controls changed during stalled ACCESS");
            end
            if (psel && !penable) begin
                check(!previous_setup && !transfer_active,
                    "SETUP repeated or begun before previous transaction completed");
                case (phase)
                    0: begin
                        check(pwrite && paddr == 32'h04 && pwdata == 0,
                            "Expected first write SYS_SERV_CMD04=00");
                        response_data <= 0;
                    end
                    1: begin
                        check(pwrite && paddr == 32'h18 && pwdata == 4,
                            "Expected second write MBX_RCNT18=4 (no input mailbox writes)");
                        response_data <= 0;
                    end
                    2: begin
                        check(pwrite && paddr == 32'h20 && pwdata == 0,
                            "Expected third write MBX_RADRDESC20=0");
                        response_data <= 0;
                    end
                    3: begin
                        check(pwrite && paddr == 32'h0c && pwdata == 1,
                            "Expected fourth write SYS_SERV_REQ0c=1");
                        response_data <= 0;
                    end
                    4: begin
                        check(!pwrite && paddr == 32'h30,
                            "Must poll USER RDVLD BEFORE EACH RDATA read");
                        if (command_error_word == words_seen)
                            response_data <= 32'hfffffff7;
                        else if (words_seen >= early_words)
                            response_data <= 32'hcafe0000;
                        else if (never_valid_word == words_seen ||
                            valid_polls[words_seen] < valid_delay[words_seen])
                            response_data <= 32'hcafe0001;
                        else if (last_word_busy_clear && words_seen == 3)
                            response_data <= 32'hcafe0002;
                        else response_data <= 32'hcafe0003;
                    end
                    5: begin
                        check(!pwrite && paddr == 32'h2c,
                            "Expected exactly one RDATA read after RDVLD");
                        check(words_seen < 4, "More than four mailbox data reads");
                        response_data <= dsn_words[words_seen];
                    end
                    6: begin
                        check(!pwrite && paddr == 32'h30,
                            "Must poll final USER busy0 before STATUS");
                        if (command_error_word == 4)
                            response_data <= 32'hfffffff7;
                        else if (never_busy_clear || final_polls < final_delay)
                            response_data <= 32'hcafe0003;
                        else response_data <= 32'hcafe0002;
                    end
                    7: begin
                        check(!pwrite && paddr == 32'h08,
                            "Expected STATUS08 after busy0, not an acknowledgement write");
                        response_data <= status_value;
                    end
                    default: check(1'b0, "Unexpected transfer after terminal service response");
                endcase
                saved_addr = paddr;
                saved_data = pwdata;
                saved_write = pwrite;
                transfer_active <= 1;
                transfer_error <= (setup_count == fault_transfer);
                transfer_stall <= (setup_count == stall_transfer);
                wait_target <= selected_wait(setup_count);
                wait_seen <= 0;
                setup_count = setup_count + 1;
                total_setups = total_setups + 1;
            end
            if (psel && penable) begin
                check(transfer_active, "ACCESS has no preceding SETUP");
                check(paddr === saved_addr && pwrite === saved_write &&
                    pwdata === saved_data, "SETUP/ACCESS address, direction or data changed");
                if (!previous_stall) check(previous_setup, "ACCESS was not preceded by SETUP");
                if (!pready) begin
                    wait_seen <= wait_seen + 1;
                    if (pslverr) injected_wait_errors = injected_wait_errors + 1;
                end else begin
                    transfer_active <= 0;
                    transfer_count = transfer_count + 1;
                    if (wait_seen == 0) zero_wait_transfers = zero_wait_transfers + 1;
                    else if (wait_seen == 2) two_wait_transfers = two_wait_transfers + 1;
                    else other_wait_transfers = other_wait_transfers + 1;
                    if (pslverr) begin
                        actual_apb_errors = actual_apb_errors + 1;
                        phase = 8;
                    end else begin
                        case (phase)
                            0, 1, 2, 3: phase = phase + 1;
                            4: begin
                                valid_polls[words_seen] = valid_polls[words_seen] + 1;
                                if (response_data[2]) phase = 8;
                                else if (response_data[1]) phase = 5;
                                else if (!response_data[0]) phase = 7;
                            end
                            5: begin
                                words_seen = words_seen + 1;
                                phase = (words_seen == 4) ? 6 : 4;
                            end
                            6: begin
                                final_polls = final_polls + 1;
                                if (response_data[2]) phase = 8;
                                else if (!response_data[0]) phase = 7;
                            end
                            7: phase = 8;
                        endcase
                    end
                end
            end
            previous_setup = psel && !penable;
            previous_stall = psel && penable && !pready;
            previous_addr = paddr;
            previous_data = pwdata;
            previous_write = pwrite;
        end
    end

    always @(negedge clk) begin
        if (!resetn) begin
            previous_done = 0;
            done_edges = 0;
            master_done_pulses = 0;
        end else begin
            if (done && !previous_done) done_edges = done_edges + 1;
            if (dut.u_master.done) begin
                master_done_pulses = master_done_pulses + 1;
                if (dut.u_master.apb_timeout)
                    check(wait_seen == WAIT_LIMIT,
                        "APB watchdog must report after exactly MAX_APB_WAIT_CYCLES stalled samples");
            end
            previous_done = done;
            check(!(pass && fail), "PASS and FAIL cannot both be asserted");
            if (done) check(!busy, "DONE asserted while reader BUSY");
        end
    end

    task tick;
        input integer count;
        integer n;
        begin
            for (n = 0; n < count; n = n + 1) begin
                @(negedge clk);
                #1;
            end
        end
    endtask

    task defaults;
        begin
            valid_delay[0] = 0; valid_delay[1] = 0;
            valid_delay[2] = 0; valid_delay[3] = 0;
            final_delay = 0; early_words = 4;
            command_error_word = -1; never_valid_word = -1;
            wait_mode = 0; fault_transfer = -1; stall_transfer = -1;
            never_busy_clear = 0; spurious_wait_error = 0;
            release_stall = 0; last_word_busy_clear = 0;
            status_value = 32'hb6d90000;
        end
    endtask

    task begin_case;
        input [8*120-1:0] name;
        begin
            @(negedge clk);
            #1;
            case_name = name;
            resetn = 0;
            start_raw = 0;
            defaults;
            tick(4);
            resetn = 1;
            tick(3);
            check(!psel && !penable && !busy && !done && !pass && !fail,
                "Reset/idle handshake outputs are not zero");
            check(dsn === 0 && service_status === 0 && error_code === 0,
                "Reset must clear DSN/status/error");
        end
    endtask

    task pulse_start;
        begin
            start_raw = 1;
            tick(3);
            start_raw = 0;
            tick(3);
        end
    endtask

    task launch;
        begin
            pulse_start;
            check(busy && !done && !pass && !fail,
                "Fresh synchronized START edge did not begin a clean transaction");
            check(dsn === 0 && service_status === 0 && error_code === 0,
                "New START must clear old DSN/status/error results");
        end
    endtask

    task expect_result;
        input [7:0] expected_error;
        input [15:0] expected_status;
        input integer expected_words;
        integer n;
        begin
            n = 0;
            while (!done && n < 5000) begin tick(1); n = n + 1; end
            check(done, "Scenario exceeded bounded simulation completion time");
            check(!busy && pass === (expected_error == 0) &&
                fail === (expected_error != 0), "Completion PASS/FAIL/BUSY flags incorrect");
            check(error_code === expected_error, "Incorrect error code");
            check(service_status === expected_status, "Incorrect low16 service status");
            check(dsn === assembled(expected_words),
                "Incorrect 128-bit assembly/partial DSN: first word must be bits31:0");
            check(words_seen == expected_words, "Incorrect number of completed mailbox words");
            tick(3);
            check(done_edges == 1, "Expected exactly one reader completion edge");
        end
    endtask

    task passed_case;
        begin
            cases_passed = cases_passed + 1;
            $display("PASS scenario %0d: %0s (setups=%0d transfers=%0d words=%0d at %0t)",
                cases_passed, case_name, setup_count, transfer_count, words_seen, $time);
        end
    endtask

    task wait_words;
        input integer count;
        integer n;
        begin
            n = 0;
            while ((words_seen < count || dsn !== assembled(count)) && n < 3000) begin
                tick(1); n = n + 1;
            end
            check(words_seen == count && dsn === assembled(count) && busy,
                "Could not observe expected partial DSN during operation");
        end
    endtask

    task rearm_service;
        begin
            check(!psel && !penable && !transfer_active,
                "Cannot rearm model while APB transfer is outstanding");
            phase = 0; words_seen = 0; final_polls = 0;
            for (guard = 0; guard < 4; guard = guard + 1)
                valid_polls[guard] = 0;
        end
    endtask

    task assert_reset_clear;
        begin
            resetn = 0;
            start_raw = 0;
            #1;
            check(!busy && !done && !pass && !fail && !psel && !penable,
                "Asynchronous reset did not cancel operation and idle APB");
            check(dsn === 0 && service_status === 0 && error_code === 0 &&
                !start_sync_out, "Reset did not clear partial DSN and synchronized START");
            tick(4);
        end
    endtask

    initial begin
        clk = 0; resetn = 0; start_raw = 0;
        failures = 0; cases_passed = 0; assertions = 0; finished = 0;
        total_setups = 0; zero_wait_transfers = 0; two_wait_transfers = 0;
        other_wait_transfers = 0; injected_wait_errors = 0;
        actual_apb_errors = 0; watchdog_cases = 0;
        dsn_words[0] = 32'h96a53cf0;
        dsn_words[1] = 32'h17e8b249;
        dsn_words[2] = 32'hc06d8a35;
        dsn_words[3] = 32'h5b12f7ce;
        defaults;
        $display("INFO pure Verilog2001 DSN regression: MAX_POLLS=%0d MAX_APB_WAIT_CYCLES=%0d",
            POLL_LIMIT, WAIT_LIMIT);
        $display("INFO independent expected DSN=%032h; behavioral APB/service model only", assembled(4));

        begin_case("two-flop START synchronization rise/fall and asynchronous reset");
        start_raw = 1;
        @(posedge clk); #1;
        check(!start_sync_out, "Synchronizer changed after only one rising clock");
        @(posedge clk); #1;
        check(start_sync_out, "Synchronizer did not change after two rising clocks");
        @(negedge clk); #1; start_raw = 0;
        @(posedge clk); #1;
        check(start_sync_out, "Synchronizer fell after only one rising clock");
        @(posedge clk); #1;
        check(!start_sync_out, "Synchronizer did not fall after two rising clocks");
        assert_reset_clear;
        passed_case;

        begin_case("success with zero APB waits and exact four-word assembly");
        launch; expect_result(0, 0, 4);
        check(setup_count == 14 && transfer_count == 14,
            "Zero-delay service must use 4 writes + 4 USER/RDATA pairs + USER/STATUS");
        check(dsn[31:0] === dsn_words[0] && dsn[127:96] === dsn_words[3],
            "First/fourth mailbox words placed in wrong end of DSN");
        passed_case;

        begin_case("two APB waits, initial/interword/final polls, PSLVERR ignored without PREADY");
        wait_mode = 1; spurious_wait_error = 1;
        valid_delay[0] = 2; valid_delay[1] = 1;
        valid_delay[2] = 3; valid_delay[3] = 2; final_delay = 3;
        launch; expect_result(0, 0, 4);
        check(valid_polls[0] == 3 && valid_polls[1] == 2 &&
            valid_polls[2] == 4 && valid_polls[3] == 3 && final_polls == 4,
            "Initial, every interword and final USER poll counts incorrect");
        passed_case;

        begin_case("varied 0/1/2/5/10 APB waits and per-word/final poll-limit boundary");
        wait_mode = 2;
        valid_delay[0] = 7; valid_delay[1] = 7;
        valid_delay[2] = 7; valid_delay[3] = 7; final_delay = 7;
        launch; expect_result(0, 0, 4);
        check(valid_polls[0] == 8 && valid_polls[1] == 8 &&
            valid_polls[2] == 8 && valid_polls[3] == 8 && final_polls == 8,
            "Final allowed poll must succeed, with limit independently reset per word");
        passed_case;

        begin_case("PREADY on twelfth ACCESS cycle succeeds at watchdog boundary");
        wait_mode = 3;
        launch; expect_result(0, 0, 4); passed_case;

        begin_case("last RDVLD remains readable even when USER busy already zero");
        last_word_busy_clear = 1;
        launch; expect_result(0, 0, 4); passed_case;

        begin_case("nonzero service status AFTER all four data words");
        status_value = 32'hf12300d3;
        launch; expect_result(8'h01, 16'h00d3, 4); passed_case;

        begin_case("early service failure without data still reads low16 STATUS");
        early_words = 0; status_value = 32'habcd1234;
        launch; expect_result(8'h01, 16'h1234, 0);
        check(setup_count == 6, "Early completion must use USER then STATUS, no RDATA");
        passed_case;

        begin_case("early success status without data reports incomplete07, ignores upper16");
        early_words = 0; status_value = 32'hffff0000;
        launch; expect_result(8'h07, 0, 0); passed_case;

        begin_case("early completion after two words reports incomplete07 with exact partial DSN");
        early_words = 2;
        launch; expect_result(8'h07, 0, 2); passed_case;

        begin_case("CMDERROR05 on initial USER overrides simultaneous RDVLD");
        command_error_word = 0;
        launch; expect_result(8'h05, 0, 0); passed_case;

        begin_case("CMDERROR05 between words preserves only completed words");
        command_error_word = 2;
        launch; expect_result(8'h05, 0, 2); passed_case;

        begin_case("CMDERROR05 during final busy polling");
        command_error_word = 4;
        launch; expect_result(8'h05, 0, 4); passed_case;

        begin_case("initial RDVLD timeout04 after exactly MAX_POLLS polls");
        never_valid_word = 0;
        launch; expect_result(8'h04, 0, 0);
        check(valid_polls[0] == POLL_LIMIT, "Initial RDVLD timeout poll count incorrect");
        passed_case;

        begin_case("interword RDVLD timeout04 after exactly MAX_POLLS polls");
        never_valid_word = 2;
        launch; expect_result(8'h04, 0, 2);
        check(valid_polls[2] == POLL_LIMIT, "Interword RDVLD timeout poll count incorrect");
        passed_case;

        begin_case("final busy timeout04 after four words despite RDVLD remaining high");
        never_busy_clear = 1;
        launch; expect_result(8'h04, 0, 4);
        check(final_polls == POLL_LIMIT, "Final busy timeout poll count incorrect");
        passed_case;

        begin_case("APB PSLVERR06 on CMD write with PREADY");
        fault_transfer = 0;
        launch; expect_result(8'h06, 0, 0); passed_case;

        begin_case("APB PSLVERR06 on REQ write after two waits");
        wait_mode = 1; fault_transfer = 3;
        launch; expect_result(8'h06, 0, 0); passed_case;

        begin_case("APB PSLVERR06 on initial USER read");
        fault_transfer = 4;
        launch; expect_result(8'h06, 0, 0); passed_case;

        begin_case("APB PSLVERR06 on RDATA read does not assemble invalid data");
        fault_transfer = 5;
        launch; expect_result(8'h06, 0, 0); passed_case;

        begin_case("APB PSLVERR06 on STATUS read leaves service status unlatched");
        fault_transfer = 13;
        launch; expect_result(8'h06, 0, 4); passed_case;

        begin_case("permanent APB stall reports09 once, holds ACCESS, ignores new START");
        stall_transfer = 0; spurious_wait_error = 1;
        launch; expect_result(8'h09, 0, 0);
        watchdog_cases = watchdog_cases + 1;
        check(setup_count == 1 && transfer_count == 0 && psel && penable && !pready,
            "Watchdog must leave timed-out APB transfer outstanding");
        check(wait_seen >= WAIT_LIMIT && master_done_pulses == 1,
            "Watchdog timeout missing or duplicated");
        before_setups = setup_count;
        before_done = done_edges;
        before_master_done = master_done_pulses;
        pulse_start; pulse_start; tick(30);
        check(!busy && done && fail && error_code == 8'h09 &&
            setup_count == before_setups && done_edges == before_done &&
            master_done_pulses == before_master_done && psel && penable && !pready,
            "START during timed-out masterbusy retriggered or cancelled stalled ACCESS");
        passed_case;

        case_name = "late PREADY suppresses duplicate completion; held START ignored; fresh edge recovers";
        start_raw = 1; tick(4);
        release_stall = 1; tick(12);
        check(!psel && !penable && !busy && done && error_code == 8'h09 &&
            setup_count == 1 && transfer_count == 1 && done_edges == 1 &&
            master_done_pulses == 1, "Late PREADY generated duplicate result or replayed held START");
        defaults; rearm_service;
        tick(10);
        check(setup_count == 1 && !busy, "Held START triggered automatically once master became idle");
        start_raw = 0; tick(4);
        launch;
        // First timeout result remains counted, so this is completion edge2.
        before_done = done_edges;
        guard = 0;
        while (!done && guard < 3000) begin tick(1); guard = guard + 1; end
        check(done && pass && !fail && !busy && error_code == 0 && service_status == 0 &&
            dsn === assembled(4) && words_seen == 4, "Fresh START failed to recover without reset after late PREADY");
        tick(3);
        check(done_edges == 2 && setup_count == 15 && transfer_count == 15 &&
            master_done_pulses == 15, "Recovery transfer/completion accounting incorrect");
        passed_case;

        begin_case("START held high through completion cannot retrigger");
        start_raw = 1; tick(4);
        expect_result(0, 0, 4);
        before_setups = setup_count;
        tick(40);
        check(done && pass && !busy && setup_count == before_setups && done_edges == 1,
            "Held START retriggered completed operation");
        passed_case;

        case_name = "second fresh START clears previous successful DSN/status and reruns";
        start_raw = 0; tick(4); rearm_service;
        launch;
        guard = 0;
        while (!done && guard < 3000) begin tick(1); guard = guard + 1; end
        check(done && pass && !fail && dsn === assembled(4) && error_code == 0,
            "Repeated fresh START did not succeed");
        tick(3);
        check(done_edges == 2 && setup_count == 28 && transfer_count == 28,
            "Repeated START completion or transfer count incorrect");
        passed_case;

        begin_case("START edges while reader busy are ignored and not queued");
        wait_mode = 1; valid_delay[1] = 5; valid_delay[2] = 5;
        launch; wait_words(1);
        pulse_start; pulse_start;
        check(busy, "Busy-edge test did not actually inject edges during operation");
        expect_result(0, 0, 4);
        before_setups = setup_count; tick(40);
        check(setup_count == before_setups && done_edges == 1 && !busy,
            "START during readerbusy was queued or retriggered after completion");
        passed_case;

        begin_case("asynchronous reset during stalled APB ACCESS clears outputs and bus");
        stall_transfer = 5;
        launch;
        guard = 0;
        while (!(psel && penable && transfer_stall) && guard < 3000) begin
            tick(1); guard = guard + 1;
        end
        check(psel && penable && !pready && busy, "Reset test did not reach active stalled RDATA");
        assert_reset_clear; passed_case;

        case_name = "fresh START succeeds after reset during stalled APB operation";
        defaults; resetn = 1; tick(3);
        launch; expect_result(0, 0, 4); passed_case;

        begin_case("asynchronous reset clears an observed two-word partial DSN");
        wait_mode = 1; valid_delay[2] = 5;
        launch; wait_words(2);
        check(dsn[63:0] !== 0 && dsn[127:64] === 0,
            "Partial DSN clear test did not first observe two nonzero words");
        assert_reset_clear; passed_case;

        case_name = "fresh START succeeds after partial-DSN reset";
        defaults; resetn = 1; tick(3);
        launch; expect_result(0, 0, 4); passed_case;

        check(cases_passed == 30, "Regression scenario count changed unexpectedly");
        check(zero_wait_transfers > 0 && two_wait_transfers > 0 && other_wait_transfers > 0,
            "APB zero/two/varied wait-state coverage missing");
        check(injected_wait_errors > 0 && actual_apb_errors == 5 && watchdog_cases == 1,
            "PSLVERR/PREADY qualification or watchdog scenario coverage missing");
        finished = 1;
        $display("PASS SUMMARY scenarios=%0d failures=%0d assertions=%0d setups=%0d",
            cases_passed, failures, assertions, total_setups);
        $display("PASS COVERAGE zero_wait=%0d two_wait=%0d other_wait=%0d ignored_PSLVERR_wait_cycles=%0d completed_APB_errors=%0d watchdog_cases=%0d",
            zero_wait_transfers, two_wait_transfers, other_wait_transfers,
            injected_wait_errors, actual_apb_errors, watchdog_cases);
        $finish;
    end

    initial begin
        #1000000;
        check(1'b0, "Global regression watchdog expired");
    end
endmodule
