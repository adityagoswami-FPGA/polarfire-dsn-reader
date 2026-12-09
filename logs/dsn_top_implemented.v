`timescale 1 ns/100 ps
// Version: 2025.1 2025.1.0.14


module 
        snvm_apb3_master_40000000_0s_1s_18446744073709551614s_18446744073709551615s_Z2(
        
       poll_count,
       stage_ns_0,
       stage_ns_5,
       stage_ns_3,
       stage_ns_2,
       stage_ns_1,
       stage_ns_7,
       stage,
       dsn_8_50,
       dsn_8_18,
       dsn_8_26,
       dsn_8_41,
       dsn_8_14,
       dsn_8_32,
       dsn_8_0,
       dsn_8_15,
       dsn_8_2,
       dsn_8_1,
       dsn_8_34,
       dsn_8_33,
       dsn_8_66,
       dsn_8_65,
       dsn_8_13,
       dsn_8_12,
       dsn_8_11,
       dsn_8_10,
       dsn_8_9,
       dsn_8_8,
       dsn_8_7,
       dsn_8_6,
       dsn_8_4,
       dsn_8_3,
       dsn_8_47,
       dsn_8_46,
       dsn_8_45,
       dsn_8_44,
       dsn_8_43,
       dsn_8_40,
       dsn_8_77,
       dsn_8_72,
       dsn_8_70,
       dsn_8_64,
       dsn_8_109,
       dsn_8_104,
       dsn_8_102,
       dsn_8_96,
       dsn_50,
       dsn_18,
       dsn_26,
       dsn_41,
       dsn_14,
       dsn_32,
       dsn_0,
       dsn_15,
       dsn_2,
       dsn_1,
       dsn_34,
       dsn_33,
       dsn_66,
       dsn_65,
       dsn_13,
       dsn_12,
       dsn_11,
       dsn_10,
       dsn_9,
       dsn_8_d0,
       dsn_7,
       dsn_6,
       dsn_4,
       dsn_3,
       dsn_47,
       dsn_46,
       dsn_45,
       dsn_44,
       dsn_43,
       dsn_40,
       dsn_77,
       dsn_72,
       dsn_70,
       dsn_64,
       dsn_109,
       dsn_104,
       dsn_102,
       dsn_96,
       service_status_5_15,
       service_status_5_3,
       service_status_5_9,
       service_status_5_11,
       service_status_5_10,
       service_status_5_6,
       service_status_5_2,
       service_status_5_1,
       service_status_5_13,
       service_status_5_8,
       service_status_5_0,
       service_status_15,
       service_status_3,
       service_status_9,
       service_status_11,
       service_status_10,
       service_status_6,
       service_status_2,
       service_status_1,
       service_status_13,
       service_status_8,
       service_status_0,
       un19_li_0,
       un19_li_2,
       un19_i_0,
       state_d_li_i_0_0,
       state_0,
       received_words,
       apb_req_addr,
       APBS_PADDR,
       APBS_PRDATA,
       apb_read_data,
       apb_req_wdata_0,
       apb_req_wdata_2,
       APBS_PWDATA_0,
       APBS_PWDATA_2,
       state,
       error_code_2_sqmuxa_1_1z,
       poll_counte,
       un1_poll_countlt22,
       N_489_i,
       un1_service_status_0_sqmuxa_8_1z,
       N_492_i,
       pass_1_sqmuxa_1z,
       error_code_4_sqmuxa_1z,
       N_381_i,
       N_383_i,
       N_379_i,
       APBS_PREADY,
       fail_8,
       fail_1_sqmuxa,
       fail,
       m13_e_3,
       N_437_i_1z,
       N_435_i,
       N_436_i,
       error_code_1_sqmuxa_1,
       dsn_1_sqmuxa_5,
       dsn_1_sqmuxa_1,
       request,
       busy_7,
       busy,
       N_501,
       N_204_i,
       state_10_sqmuxa,
       N_396_i,
       busy7,
       N_16_i,
       APBS_PENABLE,
       un1_done_0_sqmuxa_1z,
       state_74_d,
       N_407,
       un1_apb_req_addr23_2_i,
       un1_service_status_0_sqmuxa_10_1z,
       N_500_i,
       done_0_sqmuxa,
       dsn_1_sqmuxa_3,
       dsn_1_sqmuxa_7,
       busy14,
       apb_req_write,
       APBS_PWRITE,
       apb_done,
       clk,
       dff_arst
    );
input  [22:0] poll_count;
output stage_ns_0;
output stage_ns_5;
output stage_ns_3;
output stage_ns_2;
output stage_ns_1;
output stage_ns_7;
input  [7:0] stage;
output dsn_8_50;
output dsn_8_18;
output dsn_8_26;
output dsn_8_41;
output dsn_8_14;
output dsn_8_32;
output dsn_8_0;
output dsn_8_15;
output dsn_8_2;
output dsn_8_1;
output dsn_8_34;
output dsn_8_33;
output dsn_8_66;
output dsn_8_65;
output dsn_8_13;
output dsn_8_12;
output dsn_8_11;
output dsn_8_10;
output dsn_8_9;
output dsn_8_8;
output dsn_8_7;
output dsn_8_6;
output dsn_8_4;
output dsn_8_3;
output dsn_8_47;
output dsn_8_46;
output dsn_8_45;
output dsn_8_44;
output dsn_8_43;
output dsn_8_40;
output dsn_8_77;
output dsn_8_72;
output dsn_8_70;
output dsn_8_64;
output dsn_8_109;
output dsn_8_104;
output dsn_8_102;
output dsn_8_96;
input  dsn_50;
input  dsn_18;
input  dsn_26;
input  dsn_41;
input  dsn_14;
input  dsn_32;
input  dsn_0;
input  dsn_15;
input  dsn_2;
input  dsn_1;
input  dsn_34;
input  dsn_33;
input  dsn_66;
input  dsn_65;
input  dsn_13;
input  dsn_12;
input  dsn_11;
input  dsn_10;
input  dsn_9;
input  dsn_8_d0;
input  dsn_7;
input  dsn_6;
input  dsn_4;
input  dsn_3;
input  dsn_47;
input  dsn_46;
input  dsn_45;
input  dsn_44;
input  dsn_43;
input  dsn_40;
input  dsn_77;
input  dsn_72;
input  dsn_70;
input  dsn_64;
input  dsn_109;
input  dsn_104;
input  dsn_102;
input  dsn_96;
output service_status_5_15;
output service_status_5_3;
output service_status_5_9;
output service_status_5_11;
output service_status_5_10;
output service_status_5_6;
output service_status_5_2;
output service_status_5_1;
output service_status_5_13;
output service_status_5_8;
output service_status_5_0;
input  service_status_15;
input  service_status_3;
input  service_status_9;
input  service_status_11;
input  service_status_10;
input  service_status_6;
input  service_status_2;
input  service_status_1;
input  service_status_13;
input  service_status_8;
input  service_status_0;
output un19_li_0;
output un19_li_2;
output un19_i_0;
output state_d_li_i_0_0;
input  [1:0] state_0;
input  [2:0] received_words;
input  [5:2] apb_req_addr;
output [5:2] APBS_PADDR;
input  [31:0] APBS_PRDATA;
output [31:0] apb_read_data;
input  apb_req_wdata_0;
input  apb_req_wdata_2;
output APBS_PWDATA_0;
output APBS_PWDATA_2;
output [1:0] state;
output error_code_2_sqmuxa_1_1z;
output poll_counte;
output un1_poll_countlt22;
output N_489_i;
output un1_service_status_0_sqmuxa_8_1z;
output N_492_i;
output pass_1_sqmuxa_1z;
output error_code_4_sqmuxa_1z;
output N_381_i;
output N_383_i;
output N_379_i;
input  APBS_PREADY;
output fail_8;
input  fail_1_sqmuxa;
input  fail;
input  m13_e_3;
output N_437_i_1z;
output N_435_i;
output N_436_i;
output error_code_1_sqmuxa_1;
output dsn_1_sqmuxa_5;
output dsn_1_sqmuxa_1;
input  request;
output busy_7;
input  busy;
input  N_501;
output N_204_i;
output state_10_sqmuxa;
output N_396_i;
input  busy7;
output N_16_i;
output APBS_PENABLE;
output un1_done_0_sqmuxa_1z;
output state_74_d;
output N_407;
output un1_apb_req_addr23_2_i;
output un1_service_status_0_sqmuxa_10_1z;
output N_500_i;
output done_0_sqmuxa;
output dsn_1_sqmuxa_3;
output dsn_1_sqmuxa_7;
output busy14;
input  apb_req_write;
output APBS_PWRITE;
output apb_done;
input  clk;
input  dff_arst;

    wire [25:0] wait_count_Z;
    wire [25:25] wait_count_s_Z;
    wire [24:0] wait_count_s;
    wire [0:0] state_ns;
    wire [24:0] wait_count_cry_Z;
    wire [24:0] wait_count_cry_Y;
    wire [25:25] wait_count_s_FCO;
    wire [25:25] wait_count_s_Y;
    wire [0:0] un1_stage_3_Z;
    wire [6:4] stage_ns_i_0_Z;
    wire [7:7] stage_ns_0_a3_0;
    wire [6:6] stage_ns_i_1_Z;
    wire [4:4] stage_ns_i_2_Z;
    wire VCC, wait_counte, GND, N_9_i, N_248_i, m4_0_a3, 
        un1_saved_addr_0_sqmuxa_1_0_Z, read_data_1_sqmuxa, NN_1, NN_2, 
        wait_count_s_412_FCO, wait_count_s_412_S, wait_count_s_412_Y, 
        N_393_i, done_1_sqmuxa_1_Z, N_430, un1_apb_read_data_21_Z, 
        un1_poll_countlto19_0_Z, un1_wait_countlto12_0_Z, 
        un1_poll_countlto9_0_Z, un1_poll_countlto7_0_Z, 
        un1_wait_countlto8_i_a2_0_Z, N_445, N_394, N_215_i, 
        un1_wait_countlto20_1_Z, un1_apb_read_data_21_11_Z, 
        un1_apb_read_data_21_10_Z, un1_apb_read_data_21_9_Z, 
        un1_apb_read_data_21_8_Z, un1_wait_countlto8_i_a2_5_Z, N_366, 
        N_524, N_515, N_29, un1_state_1_i_0, poll_count_2_sqmuxa_0_0, 
        un1_wait_countlto8_i_a2_6_Z, N_512, N_442, un1_poll_countlt9, 
        poll_countlde_1, un1_wait_countlt12, un1_poll_countlt13, 
        un1_wait_countlt16, un1_poll_countlt17, un1_poll_countlt19, 
        un1_wait_countlt20, un1_wait_countlt24, busy30_Z, 
        un1_wait_countlto25_Z, un1_state_1_0_a3_0_0_Z, N_123, N_122, 
        N_121, N_120;
    
    ARI1 #( .INIT(20'h48800) )  \wait_count_cry[13]  (.A(VCC), .B(
        state[1]), .C(wait_count_Z[13]), .D(GND), .FCI(
        wait_count_cry_Z[12]), .S(wait_count_s[13]), .Y(
        wait_count_cry_Y[13]), .FCO(wait_count_cry_Z[13]));
    CFG4 #( .INIT(16'h00CA) )  \service_status_5[6]  (.A(
        service_status_6), .B(apb_read_data[6]), .C(state_10_sqmuxa), 
        .D(N_500_i), .Y(service_status_5_6));
    CFG4 #( .INIT(16'h00CA) )  \service_status_5[11]  (.A(
        service_status_11), .B(apb_read_data[11]), .C(state_10_sqmuxa), 
        .D(N_500_i), .Y(service_status_5_11));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[102]  (.A(apb_read_data[6]), .B(
        dsn_102), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_102));
    CFG3 #( .INIT(8'h01) )  \un19_i_a4[0]  (.A(stage[7]), .B(N_407), 
        .C(stage[1]), .Y(un19_li_0));
    CFG4 #( .INIT(16'h00CA) )  \service_status_5[1]  (.A(
        service_status_1), .B(apb_read_data[1]), .C(state_10_sqmuxa), 
        .D(N_500_i), .Y(service_status_5_1));
    CFG4 #( .INIT(16'h00CA) )  \service_status_5[0]  (.A(
        service_status_0), .B(apb_read_data[0]), .C(state_10_sqmuxa), 
        .D(N_500_i), .Y(service_status_5_0));
    ARI1 #( .INIT(20'h48800) )  \wait_count_cry[9]  (.A(VCC), .B(
        state[1]), .C(wait_count_Z[9]), .D(GND), .FCI(
        wait_count_cry_Z[8]), .S(wait_count_s[9]), .Y(
        wait_count_cry_Y[9]), .FCO(wait_count_cry_Z[9]));
    SLE timed_out (.D(state[1]), .CLK(clk), .EN(
        un1_saved_addr_0_sqmuxa_1_0_Z), .ALn(dff_arst), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(busy14));
    SLE \read_data[11]  (.D(APBS_PRDATA[11]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[11]));
    ARI1 #( .INIT(20'h48800) )  \wait_count_cry[20]  (.A(VCC), .B(
        state[1]), .C(wait_count_Z[20]), .D(GND), .FCI(
        wait_count_cry_Z[19]), .S(wait_count_s[20]), .Y(
        wait_count_cry_Y[20]), .FCO(wait_count_cry_Z[20]));
    SLE \read_data[17]  (.D(APBS_PRDATA[17]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[17]));
    CFG3 #( .INIT(8'h40) )  error_code_1_sqmuxa_1_0_a3 (.A(N_445), .B(
        state_d_li_i_0_0), .C(apb_read_data[2]), .Y(
        error_code_1_sqmuxa_1));
    SLE \wait_count[5]  (.D(wait_count_s[5]), .CLK(clk), .EN(
        wait_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(wait_count_Z[5]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[9]  (.A(apb_read_data[9]), .B(
        dsn_9), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_9));
    SLE \read_data[21]  (.D(APBS_PRDATA[21]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[21]));
    CFG4 #( .INIT(16'h0080) )  un1_service_status_0_sqmuxa_9_0_a4_0 (
        .A(apb_read_data[1]), .B(state_d_li_i_0_0), .C(stage[4]), .D(
        apb_read_data[2]), .Y(N_442));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[14]  (.A(apb_read_data[14]), .B(
        dsn_14), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_14));
    ARI1 #( .INIT(20'h48800) )  \wait_count_cry[18]  (.A(VCC), .B(
        state[1]), .C(wait_count_Z[18]), .D(GND), .FCI(
        wait_count_cry_Z[17]), .S(wait_count_s[18]), .Y(
        wait_count_cry_Y[18]), .FCO(wait_count_cry_Z[18]));
    ARI1 #( .INIT(20'h48800) )  \wait_count_cry[16]  (.A(VCC), .B(
        state[1]), .C(wait_count_Z[16]), .D(GND), .FCI(
        wait_count_cry_Z[15]), .S(wait_count_s[16]), .Y(
        wait_count_cry_Y[16]), .FCO(wait_count_cry_Z[16]));
    CFG4 #( .INIT(16'h2130) )  \received_words_5_i_o2_0_RNIS9ICH[0]  (
        .A(N_394), .B(N_500_i), .C(received_words[2]), .D(
        received_words[1]), .Y(N_383_i));
    SLE \read_data[27]  (.D(APBS_PRDATA[27]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[27]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[47]  (.A(apb_read_data[15]), .B(
        dsn_47), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_47));
    SLE \wait_count[4]  (.D(wait_count_s[4]), .CLK(clk), .EN(
        wait_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(wait_count_Z[4]));
    CFG4 #( .INIT(16'hFAF2) )  poll_count_2_sqmuxa_0_RNIGETNT (.A(
        poll_count_2_sqmuxa_0_0), .B(poll_count[22]), .C(
        poll_countlde_1), .D(un1_poll_countlt22), .Y(poll_counte));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[43]  (.A(apb_read_data[11]), .B(
        dsn_43), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_43));
    ARI1 #( .INIT(20'h48800) )  \wait_count_cry[5]  (.A(VCC), .B(
        state[1]), .C(wait_count_Z[5]), .D(GND), .FCI(
        wait_count_cry_Z[4]), .S(wait_count_s[5]), .Y(
        wait_count_cry_Y[5]), .FCO(wait_count_cry_Z[5]));
    ARI1 #( .INIT(20'h48800) )  \wait_count_cry[8]  (.A(VCC), .B(
        state[1]), .C(wait_count_Z[8]), .D(GND), .FCI(
        wait_count_cry_Z[7]), .S(wait_count_s[8]), .Y(
        wait_count_cry_Y[8]), .FCO(wait_count_cry_Z[8]));
    CFG4 #( .INIT(16'h70F0) )  un1_poll_countlto7 (.A(poll_count[1]), 
        .B(poll_count[0]), .C(un1_poll_countlto7_0_Z), .D(m13_e_3), .Y(
        un1_poll_countlt9));
    SLE \wait_count[12]  (.D(wait_count_s[12]), .CLK(clk), .EN(
        wait_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(wait_count_Z[12]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[70]  (.A(apb_read_data[6]), .B(
        dsn_70), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_70));
    CFG4 #( .INIT(16'hF222) )  un1_state_1_0_0 (.A(
        un1_state_1_0_a3_0_0_Z), .B(APBS_PREADY), .C(state[0]), .D(
        state[1]), .Y(un1_state_1_i_0));
    CFG3 #( .INIT(8'h0E) )  busy_7_f0 (.A(busy), .B(N_500_i), .C(
        un1_done_0_sqmuxa_1z), .Y(busy_7));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[26]  (.A(apb_read_data[26]), .B(
        dsn_26), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_26));
    SLE \read_data[10]  (.D(APBS_PRDATA[10]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[10]));
    CFG4 #( .INIT(16'h00CA) )  \service_status_5[8]  (.A(
        service_status_8), .B(NN_2), .C(state_10_sqmuxa), .D(N_500_i), 
        .Y(service_status_5_8));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[45]  (.A(NN_1), .B(dsn_45), .C(
        N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_45));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[104]  (.A(NN_2), .B(dsn_104), .C(
        N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_104));
    SLE \saved_wdata[2]  (.D(apb_req_wdata_2), .CLK(clk), .EN(m4_0_a3), 
        .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        APBS_PWDATA_2));
    SLE \wait_count[17]  (.D(wait_count_s[17]), .CLK(clk), .EN(
        wait_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(wait_count_Z[17]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[32]  (.A(apb_read_data[0]), .B(
        dsn_32), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_32));
    SLE \wait_count[10]  (.D(wait_count_s[10]), .CLK(clk), .EN(
        wait_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(wait_count_Z[10]));
    SLE \read_data[20]  (.D(APBS_PRDATA[20]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[20]));
    CFG2 #( .INIT(4'hB) )  \received_words_5_i_o2_0[0]  (.A(N_393_i), 
        .B(received_words[0]), .Y(N_394));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[33]  (.A(apb_read_data[1]), .B(
        dsn_33), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_33));
    CFG4 #( .INIT(16'h0F0E) )  fail_8_f0 (.A(fail), .B(done_0_sqmuxa), 
        .C(N_500_i), .D(fail_1_sqmuxa), .Y(fail_8));
    SLE \wait_count[0]  (.D(wait_count_s[0]), .CLK(clk), .EN(
        wait_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(wait_count_Z[0]));
    ARI1 #( .INIT(20'h48800) )  \wait_count_cry[11]  (.A(VCC), .B(
        state[1]), .C(wait_count_Z[11]), .D(GND), .FCI(
        wait_count_cry_Z[10]), .S(wait_count_s[11]), .Y(
        wait_count_cry_Y[11]), .FCO(wait_count_cry_Z[11]));
    ARI1 #( .INIT(20'h48800) )  \wait_count_cry[2]  (.A(VCC), .B(
        state[1]), .C(wait_count_Z[2]), .D(GND), .FCI(
        wait_count_cry_Z[1]), .S(wait_count_s[2]), .Y(
        wait_count_cry_Y[2]), .FCO(wait_count_cry_Z[2]));
    CFG4 #( .INIT(16'hCCFA) )  \un1_stage_3[0]  (.A(apb_read_data[2]), 
        .B(stage[7]), .C(busy30_Z), .D(N_445), .Y(un1_stage_3_Z[0]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[46]  (.A(apb_read_data[14]), .B(
        dsn_46), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_46));
    ARI1 #( .INIT(20'h48800) )  \wait_count_cry[24]  (.A(VCC), .B(
        state[1]), .C(wait_count_Z[24]), .D(GND), .FCI(
        wait_count_cry_Z[23]), .S(wait_count_s[24]), .Y(
        wait_count_cry_Y[24]), .FCO(wait_count_cry_Z[24]));
    CFG3 #( .INIT(8'h20) )  error_code_4_sqmuxa (.A(state_10_sqmuxa), 
        .B(N_430), .C(un1_apb_read_data_21_Z), .Y(
        error_code_4_sqmuxa_1z));
    CFG4 #( .INIT(16'h0001) )  \un19_i_a4[1]  (.A(stage[2]), .B(
        stage[6]), .C(stage[7]), .D(stage[3]), .Y(un19_i_0));
    ARI1 #( .INIT(20'h48800) )  \wait_count_cry[23]  (.A(VCC), .B(
        state[1]), .C(wait_count_Z[23]), .D(GND), .FCI(
        wait_count_cry_Z[22]), .S(wait_count_s[23]), .Y(
        wait_count_cry_Y[23]), .FCO(wait_count_cry_Z[23]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[11]  (.A(apb_read_data[11]), .B(
        dsn_11), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_11));
    SLE \state_Z[1]  (.D(N_9_i), .CLK(clk), .EN(VCC), .ALn(dff_arst), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(state[1]));
    CFG3 #( .INIT(8'h04) )  \stage_ns_0_o3_0[0]  (.A(state_0[1]), .B(
        busy7), .C(state_0[0]), .Y(N_500_i));
    CFG3 #( .INIT(8'h8F) )  un1_apb_req_addr23_2 (.A(N_430), .B(
        un1_apb_read_data_21_Z), .C(un1_stage_3_Z[0]), .Y(
        un1_apb_req_addr23_2_i));
    SLE \read_data[1]  (.D(APBS_PRDATA[1]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[1]));
    SLE \wait_count[3]  (.D(wait_count_s[3]), .CLK(clk), .EN(
        wait_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(wait_count_Z[3]));
    CFG2 #( .INIT(4'h1) )  un1_poll_countlto7_0 (.A(poll_count[6]), .B(
        poll_count[7]), .Y(un1_poll_countlto7_0_Z));
    CFG4 #( .INIT(16'hAE0C) )  \stage_ns_0[7]  (.A(stage_ns_0_a3_0[7]), 
        .B(stage[7]), .C(N_500_i), .D(N_524), .Y(stage_ns_7));
    CFG3 #( .INIT(8'hDC) )  \stage_ns_0[0]  (.A(state_d_li_i_0_0), .B(
        N_500_i), .C(stage[0]), .Y(stage_ns_0));
    SLE \wait_count[19]  (.D(wait_count_s[19]), .CLK(clk), .EN(
        wait_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(wait_count_Z[19]));
    ARI1 #( .INIT(20'h48800) )  \wait_count_cry[4]  (.A(VCC), .B(
        state[1]), .C(wait_count_Z[4]), .D(GND), .FCI(
        wait_count_cry_Z[3]), .S(wait_count_s[4]), .Y(
        wait_count_cry_Y[4]), .FCO(wait_count_cry_Z[4]));
    CFG4 #( .INIT(16'h7773) )  un1_poll_countlto11 (.A(poll_count[10]), 
        .B(poll_count[11]), .C(un1_poll_countlt9), .D(
        un1_poll_countlto9_0_Z), .Y(un1_poll_countlt13));
    CFG2 #( .INIT(4'h7) )  un1_wait_countlto12_0 (.A(wait_count_Z[11]), 
        .B(wait_count_Z[12]), .Y(un1_wait_countlto12_0_Z));
    CFG2 #( .INIT(4'h8) )  done_1_sqmuxa_i_a2 (.A(busy14), .B(apb_done)
        , .Y(N_215_i));
    SLE \wait_count[7]  (.D(wait_count_s[7]), .CLK(clk), .EN(
        wait_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(wait_count_Z[7]));
    CFG4 #( .INIT(16'h1101) )  \stage_ns_i_1_RNIL690A[6]  (.A(
        stage_ns_i_1_Z[6]), .B(N_500_i), .C(stage[5]), .D(
        state_d_li_i_0_0), .Y(N_492_i));
    CFG4 #( .INIT(16'h0004) )  dsn_1_sqmuxa_3_0_a4 (.A(
        received_words[2]), .B(received_words[0]), .C(
        received_words[1]), .D(N_393_i), .Y(dsn_1_sqmuxa_3));
    CFG4 #( .INIT(16'h0001) )  un1_apb_read_data_21_11 (.A(
        apb_read_data[2]), .B(apb_read_data[1]), .C(apb_read_data[15]), 
        .D(apb_read_data[0]), .Y(un1_apb_read_data_21_11_Z));
    CFG4 #( .INIT(16'h0D00) )  \stage_ns_i_a3[4]  (.A(apb_read_data[0])
        , .B(apb_read_data[1]), .C(N_407), .D(N_524), .Y(N_512));
    CFG2 #( .INIT(4'hE) )  un1_service_status_0_sqmuxa_8 (.A(N_500_i), 
        .B(pass_1_sqmuxa_1z), .Y(un1_service_status_0_sqmuxa_8_1z));
    CFG4 #( .INIT(16'hF777) )  un1_wait_countlto22 (.A(
        wait_count_Z[22]), .B(wait_count_Z[21]), .C(
        un1_wait_countlto20_1_Z), .D(un1_wait_countlt20), .Y(
        un1_wait_countlt24));
    CFG4 #( .INIT(16'h00CA) )  \service_status_5[9]  (.A(
        service_status_9), .B(apb_read_data[9]), .C(state_10_sqmuxa), 
        .D(N_500_i), .Y(service_status_5_9));
    ARI1 #( .INIT(20'h48800) )  \wait_count_s[25]  (.A(VCC), .B(
        state[1]), .C(wait_count_Z[25]), .D(GND), .FCI(
        wait_count_cry_Z[24]), .S(wait_count_s_Z[25]), .Y(
        wait_count_s_Y[25]), .FCO(wait_count_s_FCO[25]));
    CFG3 #( .INIT(8'h01) )  un1_wait_countlto20_1 (.A(wait_count_Z[20])
        , .B(wait_count_Z[19]), .C(wait_count_Z[18]), .Y(
        un1_wait_countlto20_1_Z));
    CFG3 #( .INIT(8'h04) )  un1_received_words_2_0_a4 (.A(
        received_words[1]), .B(received_words[2]), .C(
        received_words[0]), .Y(N_430));
    CFG3 #( .INIT(8'h10) )  busy30 (.A(N_366), .B(un1_poll_countlt22), 
        .C(poll_count[22]), .Y(busy30_Z));
    CFG2 #( .INIT(4'hE) )  un1_service_status_0_sqmuxa_9_0_0_337_0 (.A(
        stage[5]), .B(stage[3]), .Y(N_407));
    SLE \state_Z[0]  (.D(state_ns[0]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        state[0]));
    CFG3 #( .INIT(8'h7F) )  \received_words_5_i_o2[0]  (.A(state_0[1]), 
        .B(state_0[0]), .C(stage[5]), .Y(N_393_i));
    SLE \wait_count[22]  (.D(wait_count_s[22]), .CLK(clk), .EN(
        wait_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(wait_count_Z[22]));
    CFG4 #( .INIT(16'h1110) )  un1_poll_countlto21 (.A(poll_count[20]), 
        .B(poll_count[21]), .C(un1_poll_countlt19), .D(
        un1_poll_countlto19_0_Z), .Y(un1_poll_countlt22));
    ARI1 #( .INIT(20'h48800) )  \wait_count_cry[21]  (.A(VCC), .B(
        state[1]), .C(wait_count_Z[21]), .D(GND), .FCI(
        wait_count_cry_Z[20]), .S(wait_count_s[21]), .Y(
        wait_count_cry_Y[21]), .FCO(wait_count_cry_Z[21]));
    CFG2 #( .INIT(4'h8) )  done_1_sqmuxa_1 (.A(un1_stage_3_Z[0]), .B(
        state_d_li_i_0_0), .Y(done_1_sqmuxa_1_Z));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[4]  (.A(apb_read_data[4]), .B(
        dsn_4), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_4));
    CFG2 #( .INIT(4'h1) )  apb_req_addr23_0_a2_i_a2 (.A(stage[4]), .B(
        stage[6]), .Y(N_445));
    SLE \read_data[4]  (.D(APBS_PRDATA[4]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[4]));
    CFG4 #( .INIT(16'hF2F0) )  un1_wait_countlto25_RNIKKIUO (.A(
        un1_wait_countlto25_Z), .B(APBS_PREADY), .C(m4_0_a3), .D(N_29), 
        .Y(wait_counte));
    CFG4 #( .INIT(16'h0001) )  un1_apb_read_data_21_10 (.A(
        apb_read_data[12]), .B(apb_read_data[11]), .C(apb_read_data[7])
        , .D(apb_read_data[3]), .Y(un1_apb_read_data_21_10_Z));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[72]  (.A(NN_2), .B(dsn_72), .C(
        N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_72));
    SLE \wait_count[20]  (.D(wait_count_s[20]), .CLK(clk), .EN(
        wait_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(wait_count_Z[20]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[77]  (.A(NN_1), .B(dsn_77), .C(
        N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_77));
    CFG2 #( .INIT(4'h4) )  state_s1_0_a3 (.A(state_0[1]), .B(
        state_0[0]), .Y(state_74_d));
    CFG2 #( .INIT(4'h6) )  APBS_PSEL_0_x2_i_x2 (.A(state[1]), .B(
        state[0]), .Y(N_16_i));
    SLE \read_data[7]  (.D(APBS_PRDATA[7]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[7]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[10]  (.A(apb_read_data[10]), .B(
        dsn_10), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_10));
    CFG4 #( .INIT(16'hB1A0) )  \stage_ns_0[3]  (.A(state_d_li_i_0_0), 
        .B(N_500_i), .C(stage[2]), .D(stage[3]), .Y(stage_ns_3));
    GND GND_Z (.Y(GND));
    CFG4 #( .INIT(16'h8000) )  un1_wait_countlto8_i_a2_5 (.A(
        wait_count_Z[5]), .B(wait_count_Z[4]), .C(wait_count_Z[3]), .D(
        wait_count_Z[2]), .Y(un1_wait_countlto8_i_a2_5_Z));
    SLE \read_data[13]  (.D(APBS_PRDATA[13]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(NN_1));
    CFG3 #( .INIT(8'h20) )  \stage_ns_i_a3_2[4]  (.A(stage[5]), .B(
        N_501), .C(received_words[1]), .Y(N_515));
    SLE \wait_count[11]  (.D(wait_count_s[11]), .CLK(clk), .EN(
        wait_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(wait_count_Z[11]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[44]  (.A(apb_read_data[12]), .B(
        dsn_44), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_44));
    SLE \wait_count[18]  (.D(wait_count_s[18]), .CLK(clk), .EN(
        wait_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(wait_count_Z[18]));
    CFG4 #( .INIT(16'h0001) )  un1_apb_read_data_21_9 (.A(
        apb_read_data[14]), .B(apb_read_data[10]), .C(apb_read_data[9])
        , .D(apb_read_data[4]), .Y(un1_apb_read_data_21_9_Z));
    VCC VCC_Z (.Y(VCC));
    CFG4 #( .INIT(16'h5755) )  un1_wait_countlto25 (.A(
        wait_count_Z[25]), .B(wait_count_Z[24]), .C(wait_count_Z[23]), 
        .D(un1_wait_countlt24), .Y(un1_wait_countlto25_Z));
    SLE \saved_addr[5]  (.D(apb_req_addr[5]), .CLK(clk), .EN(m4_0_a3), 
        .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        APBS_PADDR[5]));
    CFG2 #( .INIT(4'h8) )  error_code_1_sqmuxa_1_0_a3_2 (.A(state_0[1])
        , .B(state_0[0]), .Y(state_d_li_i_0_0));
    CFG4 #( .INIT(16'h0111) )  un1_wait_countlto10 (.A(wait_count_Z[9])
        , .B(wait_count_Z[10]), .C(un1_wait_countlto8_i_a2_6_Z), .D(
        un1_wait_countlto8_i_a2_5_Z), .Y(un1_wait_countlt12));
    SLE \read_data[23]  (.D(APBS_PRDATA[23]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[23]));
    SLE \read_data[0]  (.D(APBS_PRDATA[0]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[0]));
    CFG2 #( .INIT(4'h8) )  un1_wait_countlto8_i_a2_0 (.A(
        wait_count_Z[0]), .B(wait_count_Z[1]), .Y(
        un1_wait_countlto8_i_a2_0_Z));
    SLE \read_data[12]  (.D(APBS_PRDATA[12]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[12]));
    CFG2 #( .INIT(4'hD) )  apb_req_addr23_0_a2_i_a2_RNIVUCA9 (.A(N_445)
        , .B(stage[1]), .Y(N_435_i));
    CFG2 #( .INIT(4'h2) )  state_s2_0_a2_0_a2_RNIDNS74 (.A(
        APBS_PENABLE), .B(busy14), .Y(N_29));
    SLE \wait_count[15]  (.D(wait_count_s[15]), .CLK(clk), .EN(
        wait_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(wait_count_Z[15]));
    CFG4 #( .INIT(16'h0040) )  dsn_1_sqmuxa_7_0_a4 (.A(
        received_words[2]), .B(received_words[0]), .C(
        received_words[1]), .D(N_393_i), .Y(dsn_1_sqmuxa_7));
    CFG4 #( .INIT(16'h0010) )  dsn_1_sqmuxa_5_0_a4 (.A(
        received_words[2]), .B(received_words[0]), .C(
        received_words[1]), .D(N_393_i), .Y(dsn_1_sqmuxa_5));
    ARI1 #( .INIT(20'h48800) )  \wait_count_cry[6]  (.A(VCC), .B(
        state[1]), .C(wait_count_Z[6]), .D(GND), .FCI(
        wait_count_cry_Z[5]), .S(wait_count_s[6]), .Y(
        wait_count_cry_Y[6]), .FCO(wait_count_cry_Z[6]));
    SLE \read_data[22]  (.D(APBS_PRDATA[22]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[22]));
    CFG3 #( .INIT(8'h40) )  read_data_1_sqmuxa_0_a3 (.A(APBS_PWRITE), 
        .B(N_29), .C(APBS_PREADY), .Y(read_data_1_sqmuxa));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[34]  (.A(apb_read_data[2]), .B(
        dsn_34), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_34));
    SLE \saved_addr[3]  (.D(apb_req_addr[3]), .CLK(clk), .EN(m4_0_a3), 
        .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        APBS_PADDR[3]));
    CFG3 #( .INIT(8'h21) )  \received_words_5_i_o2_RNIDSMDI[0]  (.A(
        N_393_i), .B(N_500_i), .C(received_words[0]), .Y(N_379_i));
    CFG4 #( .INIT(16'h00CA) )  \service_status_5[2]  (.A(
        service_status_2), .B(apb_read_data[2]), .C(state_10_sqmuxa), 
        .D(N_500_i), .Y(service_status_5_2));
    ARI1 #( .INIT(20'h48800) )  \wait_count_cry[12]  (.A(VCC), .B(
        state[1]), .C(wait_count_Z[12]), .D(GND), .FCI(
        wait_count_cry_Z[11]), .S(wait_count_s[12]), .Y(
        wait_count_cry_Y[12]), .FCO(wait_count_cry_Z[12]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[50]  (.A(apb_read_data[18]), .B(
        dsn_50), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_50));
    CFG4 #( .INIT(16'hAAAE) )  \stage_ns_i_1[6]  (.A(stage_ns_i_0_Z[6])
        , .B(N_524), .C(stage[5]), .D(apb_read_data[0]), .Y(
        stage_ns_i_1_Z[6]));
    CFG2 #( .INIT(4'h8) )  error_code_4_sqmuxa_1 (.A(state_d_li_i_0_0), 
        .B(stage[7]), .Y(state_10_sqmuxa));
    CFG3 #( .INIT(8'h08) )  done_0_sqmuxa_0_a3 (.A(state_0[1]), .B(
        N_215_i), .C(state_0[0]), .Y(done_0_sqmuxa));
    SLE \wait_count[14]  (.D(wait_count_s[14]), .CLK(clk), .EN(
        wait_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(wait_count_Z[14]));
    CFG4 #( .INIT(16'hFEEE) )  
        un1_service_status_0_sqmuxa_9_0_a4_0_RNIOB1KJ (.A(N_442), .B(
        N_500_i), .C(N_407), .D(state_d_li_i_0_0), .Y(poll_countlde_1));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[1]  (.A(apb_read_data[1]), .B(
        dsn_1), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_1));
    SLE \read_data[2]  (.D(APBS_PRDATA[2]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[2]));
    CFG2 #( .INIT(4'hE) )  N_437_i (.A(N_407), .B(stage[0]), .Y(
        N_437_i_1z));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[41]  (.A(apb_read_data[9]), .B(
        dsn_41), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_41));
    CFG4 #( .INIT(16'hCCCD) )  \stage_ns_i_0[4]  (.A(stage[5]), .B(
        N_515), .C(stage[4]), .D(stage[3]), .Y(stage_ns_i_0_Z[4]));
    CFG3 #( .INIT(8'hFB) )  apb_req_addr23_0_a2_i_a2_RNI1G21D (.A(
        stage[5]), .B(N_445), .C(stage[2]), .Y(N_436_i));
    CFG4 #( .INIT(16'hF1F0) )  un1_saved_addr_0_sqmuxa_1_0 (.A(
        un1_wait_countlto25_Z), .B(APBS_PREADY), .C(m4_0_a3), .D(N_29), 
        .Y(un1_saved_addr_0_sqmuxa_1_0_Z));
    SLE \read_data[5]  (.D(APBS_PRDATA[5]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[5]));
    CFG4 #( .INIT(16'h7775) )  un1_wait_countlto14 (.A(
        wait_count_Z[14]), .B(wait_count_Z[13]), .C(
        un1_wait_countlto12_0_Z), .D(un1_wait_countlt12), .Y(
        un1_wait_countlt16));
    SLE \read_data[15]  (.D(APBS_PRDATA[15]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[15]));
    SLE \read_data[6]  (.D(APBS_PRDATA[6]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[6]));
    CFG3 #( .INIT(8'h10) )  poll_count_2_sqmuxa_0 (.A(N_366), .B(N_445)
        , .C(state_d_li_i_0_0), .Y(poll_count_2_sqmuxa_0_0));
    CFG3 #( .INIT(8'hEC) )  \state_ns_1_0_.m4_0  (.A(APBS_PREADY), .B(
        m4_0_a3), .C(N_29), .Y(state_ns[0]));
    SLE \read_data[25]  (.D(APBS_PRDATA[25]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[25]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[65]  (.A(apb_read_data[1]), .B(
        dsn_65), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_65));
    SLE \wait_count[9]  (.D(wait_count_s[9]), .CLK(clk), .EN(
        wait_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(wait_count_Z[9]));
    SLE \wait_count[16]  (.D(wait_count_s[16]), .CLK(clk), .EN(
        wait_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(wait_count_Z[16]));
    CFG4 #( .INIT(16'h00CA) )  \service_status_5[15]  (.A(
        service_status_15), .B(apb_read_data[15]), .C(state_10_sqmuxa), 
        .D(N_500_i), .Y(service_status_5_15));
    SLE \saved_addr[4]  (.D(apb_req_addr[4]), .CLK(clk), .EN(m4_0_a3), 
        .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        APBS_PADDR[4]));
    ARI1 #( .INIT(20'h48800) )  \wait_count_cry[19]  (.A(VCC), .B(
        state[1]), .C(wait_count_Z[19]), .D(GND), .FCI(
        wait_count_cry_Z[18]), .S(wait_count_s[19]), .Y(
        wait_count_cry_Y[19]), .FCO(wait_count_cry_Z[19]));
    CFG3 #( .INIT(8'hFD) )  done_1_sqmuxa_i (.A(state_0[1]), .B(
        N_215_i), .C(state_0[0]), .Y(N_204_i));
    CFG4 #( .INIT(16'hB1A0) )  \stage_ns_0[1]  (.A(state_d_li_i_0_0), 
        .B(N_500_i), .C(stage[0]), .D(stage[1]), .Y(stage_ns_1));
    CFG4 #( .INIT(16'h0001) )  dsn_1_sqmuxa_1_0_a4 (.A(
        received_words[2]), .B(received_words[0]), .C(
        received_words[1]), .D(N_393_i), .Y(dsn_1_sqmuxa_1));
    SLE \read_data[8]  (.D(APBS_PRDATA[8]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(NN_2));
    CFG4 #( .INIT(16'h00CE) )  \stage_ns_0_a3_0_0[7]  (.A(stage[4]), 
        .B(stage[6]), .C(apb_read_data[1]), .D(apb_read_data[0]), .Y(
        stage_ns_0_a3_0[7]));
    CFG4 #( .INIT(16'hF535) )  \stage_ns_i_0[6]  (.A(stage[6]), .B(
        received_words[1]), .C(stage[5]), .D(N_501), .Y(
        stage_ns_i_0_Z[6]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[66]  (.A(apb_read_data[2]), .B(
        dsn_66), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_66));
    SLE \wait_count[13]  (.D(wait_count_s[13]), .CLK(clk), .EN(
        wait_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(wait_count_Z[13]));
    CFG4 #( .INIT(16'h5755) )  un1_wait_countlto17 (.A(
        wait_count_Z[17]), .B(wait_count_Z[16]), .C(wait_count_Z[15]), 
        .D(un1_wait_countlt16), .Y(un1_wait_countlt20));
    SLE \wait_count[21]  (.D(wait_count_s[21]), .CLK(clk), .EN(
        wait_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(wait_count_Z[21]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[8]  (.A(NN_2), .B(dsn_8_d0), .C(
        N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_8));
    ARI1 #( .INIT(20'h48800) )  \wait_count_cry[0]  (.A(VCC), .B(
        state[1]), .C(wait_count_Z[0]), .D(GND), .FCI(
        wait_count_s_412_FCO), .S(wait_count_s[0]), .Y(
        wait_count_cry_Y[0]), .FCO(wait_count_cry_Z[0]));
    CFG2 #( .INIT(4'h7) )  un1_poll_countlto19_0 (.A(poll_count[18]), 
        .B(poll_count[19]), .Y(un1_poll_countlto19_0_Z));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[12]  (.A(apb_read_data[12]), .B(
        dsn_12), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_12));
    CFG3 #( .INIT(8'hFE) )  un1_service_status_0_sqmuxa_10 (.A(
        done_1_sqmuxa_1_Z), .B(done_0_sqmuxa), .C(N_500_i), .Y(
        un1_service_status_0_sqmuxa_10_1z));
    CFG2 #( .INIT(4'h2) )  \stage_ns_i_a3_4[4]  (.A(state_d_li_i_0_0), 
        .B(apb_read_data[2]), .Y(N_524));
    SLE \read_data[14]  (.D(APBS_PRDATA[14]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[14]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[13]  (.A(NN_1), .B(dsn_13), .C(
        N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_13));
    CFG4 #( .INIT(16'h00CA) )  \service_status_5[10]  (.A(
        service_status_10), .B(apb_read_data[10]), .C(state_10_sqmuxa), 
        .D(N_500_i), .Y(service_status_5_10));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[3]  (.A(apb_read_data[3]), .B(
        dsn_3), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_3));
    ARI1 #( .INIT(20'h48800) )  \wait_count_cry[22]  (.A(VCC), .B(
        state[1]), .C(wait_count_Z[22]), .D(GND), .FCI(
        wait_count_cry_Z[21]), .S(wait_count_s[22]), .Y(
        wait_count_cry_Y[22]), .FCO(wait_count_cry_Z[22]));
    SLE \wait_count[2]  (.D(wait_count_s[2]), .CLK(clk), .EN(
        wait_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(wait_count_Z[2]));
    SLE \wait_count[25]  (.D(wait_count_s_Z[25]), .CLK(clk), .EN(
        wait_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(wait_count_Z[25]));
    CFG3 #( .INIT(8'h02) )  \state_ns_1_0_.m4_0_a3  (.A(request), .B(
        state[0]), .C(state[1]), .Y(m4_0_a3));
    SLE saved_write (.D(apb_req_write), .CLK(clk), .EN(m4_0_a3), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        APBS_PWRITE));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[0]  (.A(apb_read_data[0]), .B(
        dsn_0), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_0));
    CFG2 #( .INIT(4'hE) )  un1_done_0_sqmuxa (.A(done_1_sqmuxa_1_Z), 
        .B(done_0_sqmuxa), .Y(un1_done_0_sqmuxa_1z));
    SLE \read_data[24]  (.D(APBS_PRDATA[24]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[24]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[15]  (.A(apb_read_data[15]), .B(
        dsn_15), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_15));
    SLE \read_data[9]  (.D(APBS_PRDATA[9]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[9]));
    CFG3 #( .INIT(8'h10) )  \un19_i_a4[2]  (.A(stage[7]), .B(stage[5]), 
        .C(N_445), .Y(un19_li_2));
    SLE \wait_count[6]  (.D(wait_count_s[6]), .CLK(clk), .EN(
        wait_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(wait_count_Z[6]));
    CFG4 #( .INIT(16'hEAFF) )  un1_apb_read_data_20_i (.A(
        apb_read_data[2]), .B(apb_read_data[1]), .C(stage[4]), .D(
        apb_read_data[0]), .Y(N_366));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[2]  (.A(apb_read_data[2]), .B(
        dsn_2), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_2));
    SLE \saved_wdata[0]  (.D(apb_req_wdata_0), .CLK(clk), .EN(m4_0_a3), 
        .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        APBS_PWDATA_0));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[40]  (.A(NN_2), .B(dsn_40), .C(
        N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_40));
    CFG4 #( .INIT(16'h00CA) )  \service_status_5[3]  (.A(
        service_status_3), .B(apb_read_data[3]), .C(state_10_sqmuxa), 
        .D(N_500_i), .Y(service_status_5_3));
    SLE \read_data[3]  (.D(APBS_PRDATA[3]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[3]));
    SLE \wait_count[1]  (.D(wait_count_s[1]), .CLK(clk), .EN(
        wait_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(wait_count_Z[1]));
    CFG3 #( .INIT(8'hFE) )  stage_tr11_i_o2 (.A(state_0[1]), .B(busy7), 
        .C(state_0[0]), .Y(N_396_i));
    CFG4 #( .INIT(16'hF0F2) )  \stage_ns_0[5]  (.A(stage[5]), .B(
        state_d_li_i_0_0), .C(N_442), .D(N_500_i), .Y(stage_ns_5));
    ARI1 #( .INIT(20'h48800) )  \wait_count_cry[7]  (.A(VCC), .B(
        state[1]), .C(wait_count_Z[7]), .D(GND), .FCI(
        wait_count_cry_Z[6]), .S(wait_count_s[7]), .Y(
        wait_count_cry_Y[7]), .FCO(wait_count_cry_Z[7]));
    SLE \wait_count[24]  (.D(wait_count_s[24]), .CLK(clk), .EN(
        wait_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(wait_count_Z[24]));
    CFG4 #( .INIT(16'h0001) )  un1_apb_read_data_21_8 (.A(NN_1), .B(
        NN_2), .C(apb_read_data[6]), .D(apb_read_data[5]), .Y(
        un1_apb_read_data_21_8_Z));
    CFG4 #( .INIT(16'h8000) )  un1_wait_countlto8_i_a2_6 (.A(
        wait_count_Z[8]), .B(wait_count_Z[7]), .C(wait_count_Z[6]), .D(
        un1_wait_countlto8_i_a2_0_Z), .Y(un1_wait_countlto8_i_a2_6_Z));
    SLE \saved_addr[2]  (.D(apb_req_addr[2]), .CLK(clk), .EN(m4_0_a3), 
        .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        APBS_PADDR[2]));
    CFG2 #( .INIT(4'h2) )  state_s2_0_a2_0_a2 (.A(state[1]), .B(
        state[0]), .Y(APBS_PENABLE));
    CFG4 #( .INIT(16'hBA10) )  \stage_ns_0[2]  (.A(state_d_li_i_0_0), 
        .B(N_500_i), .C(stage[2]), .D(stage[1]), .Y(stage_ns_2));
    ARI1 #( .INIT(20'h48800) )  \wait_count_cry[10]  (.A(VCC), .B(
        state[1]), .C(wait_count_Z[10]), .D(GND), .FCI(
        wait_count_cry_Z[9]), .S(wait_count_s[10]), .Y(
        wait_count_cry_Y[10]), .FCO(wait_count_cry_Z[10]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[96]  (.A(apb_read_data[0]), .B(
        dsn_96), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_96));
    CFG4 #( .INIT(16'h00CA) )  \service_status_5[13]  (.A(
        service_status_13), .B(NN_1), .C(state_10_sqmuxa), .D(N_500_i), 
        .Y(service_status_5_13));
    CFG3 #( .INIT(8'h20) )  error_code_2_sqmuxa_1 (.A(busy30_Z), .B(
        N_445), .C(state_d_li_i_0_0), .Y(error_code_2_sqmuxa_1_1z));
    SLE done (.D(N_248_i), .CLK(clk), .EN(VCC), .ALn(dff_arst), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(apb_done));
    ARI1 #( .INIT(20'h48800) )  \wait_count_cry[3]  (.A(VCC), .B(
        state[1]), .C(wait_count_Z[3]), .D(GND), .FCI(
        wait_count_cry_Z[2]), .S(wait_count_s[3]), .Y(
        wait_count_cry_Y[3]), .FCO(wait_count_cry_Z[3]));
    CFG2 #( .INIT(4'h7) )  un1_poll_countlto9_0 (.A(poll_count[8]), .B(
        poll_count[9]), .Y(un1_poll_countlto9_0_Z));
    CFG4 #( .INIT(16'h1101) )  \stage_ns_i_2_RNIK7C1A[4]  (.A(
        stage_ns_i_2_Z[4]), .B(N_500_i), .C(stage[5]), .D(
        state_d_li_i_0_0), .Y(N_489_i));
    CFG4 #( .INIT(16'h70F0) )  \state_ns_1_0_.N_9_i  (.A(busy14), .B(
        state[1]), .C(N_16_i), .D(APBS_PREADY), .Y(N_9_i));
    ARI1 #( .INIT(20'h48800) )  \wait_count_cry[15]  (.A(VCC), .B(
        state[1]), .C(wait_count_Z[15]), .D(GND), .FCI(
        wait_count_cry_Z[14]), .S(wait_count_s[15]), .Y(
        wait_count_cry_Y[15]), .FCO(wait_count_cry_Z[15]));
    SLE \read_data[19]  (.D(APBS_PRDATA[19]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[19]));
    SLE \read_data[31]  (.D(APBS_PRDATA[31]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[31]));
    ARI1 #( .INIT(20'h48800) )  \wait_count_cry[17]  (.A(VCC), .B(
        state[1]), .C(wait_count_Z[17]), .D(GND), .FCI(
        wait_count_cry_Z[16]), .S(wait_count_s[17]), .Y(
        wait_count_cry_Y[17]), .FCO(wait_count_cry_Z[17]));
    CFG4 #( .INIT(16'hFAFE) )  \stage_ns_i_2[4]  (.A(stage_ns_i_0_Z[4])
        , .B(stage[3]), .C(N_512), .D(state_d_li_i_0_0), .Y(
        stage_ns_i_2_Z[4]));
    SLE \read_data[29]  (.D(APBS_PRDATA[29]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[29]));
    CFG3 #( .INIT(8'h21) )  \received_words_5_i_o2_0_RNITBOTB[0]  (.A(
        N_394), .B(N_500_i), .C(received_words[1]), .Y(N_381_i));
    CFG4 #( .INIT(16'h8000) )  pass_1_sqmuxa (.A(N_430), .B(stage[7]), 
        .C(un1_apb_read_data_21_Z), .D(state_d_li_i_0_0), .Y(
        pass_1_sqmuxa_1z));
    ARI1 #( .INIT(20'h48800) )  \wait_count_cry[1]  (.A(VCC), .B(
        state[1]), .C(wait_count_Z[1]), .D(GND), .FCI(
        wait_count_cry_Z[0]), .S(wait_count_s[1]), .Y(
        wait_count_cry_Y[1]), .FCO(wait_count_cry_Z[1]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[7]  (.A(apb_read_data[7]), .B(
        dsn_7), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_7));
    CFG4 #( .INIT(16'h0F4F) )  un1_poll_countlto14 (.A(poll_count[12]), 
        .B(un1_poll_countlt13), .C(poll_count[14]), .D(poll_count[13]), 
        .Y(un1_poll_countlt17));
    CFG4 #( .INIT(16'h8000) )  un1_apb_read_data_21 (.A(
        un1_apb_read_data_21_8_Z), .B(un1_apb_read_data_21_11_Z), .C(
        un1_apb_read_data_21_10_Z), .D(un1_apb_read_data_21_9_Z), .Y(
        un1_apb_read_data_21_Z));
    SLE \read_data[16]  (.D(APBS_PRDATA[16]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[16]));
    SLE \wait_count[8]  (.D(wait_count_s[8]), .CLK(clk), .EN(
        wait_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(wait_count_Z[8]));
    SLE \read_data[18]  (.D(APBS_PRDATA[18]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[18]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[64]  (.A(apb_read_data[0]), .B(
        dsn_64), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_64));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[18]  (.A(apb_read_data[18]), .B(
        dsn_18), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_18));
    CFG2 #( .INIT(4'h8) )  done_RNO (.A(un1_state_1_i_0), .B(state[1]), 
        .Y(N_248_i));
    SLE \wait_count[23]  (.D(wait_count_s[23]), .CLK(clk), .EN(
        wait_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(wait_count_Z[23]));
    CFG2 #( .INIT(4'h1) )  un1_state_1_0_a3_0_0 (.A(
        un1_wait_countlto25_Z), .B(busy14), .Y(un1_state_1_0_a3_0_0_Z));
    SLE \read_data[26]  (.D(APBS_PRDATA[26]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[26]));
    SLE \read_data[28]  (.D(APBS_PRDATA[28]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[28]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[109]  (.A(NN_1), .B(dsn_109), .C(
        N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_109));
    CFG4 #( .INIT(16'h0004) )  un1_poll_countlto17 (.A(poll_count[15]), 
        .B(un1_poll_countlt17), .C(poll_count[17]), .D(poll_count[16]), 
        .Y(un1_poll_countlt19));
    ARI1 #( .INIT(20'h4AA00) )  wait_count_s_412 (.A(VCC), .B(state[1])
        , .C(GND), .D(GND), .FCI(VCC), .S(wait_count_s_412_S), .Y(
        wait_count_s_412_Y), .FCO(wait_count_s_412_FCO));
    SLE \read_data[30]  (.D(APBS_PRDATA[30]), .CLK(clk), .EN(
        read_data_1_sqmuxa), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(apb_read_data[30]));
    ARI1 #( .INIT(20'h48800) )  \wait_count_cry[14]  (.A(VCC), .B(
        state[1]), .C(wait_count_Z[14]), .D(GND), .FCI(
        wait_count_cry_Z[13]), .S(wait_count_s[14]), .Y(
        wait_count_cry_Y[14]), .FCO(wait_count_cry_Z[14]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[6]  (.A(apb_read_data[6]), .B(
        dsn_6), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_6));
    
endmodule


module dsn_reader_Z3(
       clk,
       resetn,
       start,
       busy,
       done,
       pass,
       fail,
       dsn,
       service_status,
       error_code,
       APBS_PSEL,
       APBS_PENABLE,
       APBS_PWRITE,
       APBS_PADDR,
       APBS_PWDATA,
       APBS_PRDATA,
       APBS_PREADY,
       APBS_PSLVERR,
       dff_arst
    );
input  clk;
input  resetn;
input  start;
output busy;
output done;
output pass;
output fail;
output [127:0] dsn;
output [15:0] service_status;
output [7:0] error_code;
output APBS_PSEL;
output APBS_PENABLE;
output APBS_PWRITE;
output [31:0] APBS_PADDR;
output [31:0] APBS_PWDATA;
input  [31:0] APBS_PRDATA;
input  APBS_PREADY;
input  APBS_PSLVERR;
input  dff_arst;

    wire [5:2] apb_req_addr_Z;
    wire [2:0] apb_req_wdata_Z;
    wire [31:0] apb_read_data;
    wire [1:0] state_Z;
    wire [7:0] stage_Z;
    wire [2:0] received_words_Z;
    wire [7:0] stage_ns;
    wire [2:0] un19_li;
    wire [1:1] un19_i;
    wire [22:0] poll_count_Z;
    wire [1:1] state_ns;
    wire [7:0] error_code_9_Z;
    wire [109:0] dsn_8;
    wire [127:5] dsn_8_Z;
    wire [15:0] service_status_5;
    wire [14:4] service_status_5_Z;
    wire [1:0] u_master_state;
    wire [3:3] state_d_li_i_0;
    wire [21:0] poll_count_cry_Z;
    wire [21:0] poll_count_s;
    wire [22:22] poll_count_s_Z;
    wire [2:2] error_code_cnst_i_a2_0_Z;
    wire [0:0] un19_li_i_0;
    wire [21:0] poll_count_cry_Y;
    wire [22:22] poll_count_s_FCO;
    wire [22:22] poll_count_s_Y;
    wire [0:0] poll_count_cry_cy_S;
    wire [0:0] poll_count_cry_cy_Y;
    wire un1_service_status_0_sqmuxa_8, un1_done_0_sqmuxa, 
        un1_service_status_0_sqmuxa_10, un1_state_Z, u_master_request, 
        apb_req_write_Z, GND, start_d_Z, VCC, busy_7, fail_8, N_69, 
        N_70, N_71, N_72, N_217, N_218, N_219, N_220, N_221, N_222, 
        N_223, N_224, poll_counte, busy7_Z, apb_done, done_0_sqmuxa, 
        error_code_1_sqmuxa_1, error_code_2_sqmuxa_1, 
        error_code_4_sqmuxa, un1_apb_req_addr23_2_i, N_204_i, 
        error_code_0_sqmuxa_1_Z, N_396_i, state_74_d, dsn_1_sqmuxa_7, 
        dsn_1_sqmuxa_5, dsn_1_sqmuxa_3, dsn_1_sqmuxa_1, busy14, 
        state_10_sqmuxa, state_ns_1_0__N_8, state_ns_1_0__N_6, N_500_i, 
        N_501, fail_1_sqmuxa_Z, state_ns_1_0__N_7, state_ns_1_0__N_33, 
        state_ns_1_0__N_63, un1_poll_countlt22, pass_1_sqmuxa, N_407, 
        state_ns_1_0__m13_e_3, state_ns_1_0__N_36_i, N_492_i, N_489_i, 
        N_436_i, N_435_i, N_437_i, N_379_i, N_383_i, N_381_i, 
        state_ns_1_0__N_35_1, state_ns_1_0__N_35_2, poll_count_cry_cy, 
        N_1027, N_1028, N_1029, N_1030, N_1031, N_1032;
    assign APBS_PADDR[31] = GND;
    assign APBS_PADDR[30] = GND;
    assign APBS_PADDR[29] = GND;
    assign APBS_PADDR[28] = GND;
    assign APBS_PADDR[27] = GND;
    assign APBS_PADDR[26] = GND;
    assign APBS_PADDR[25] = GND;
    assign APBS_PADDR[24] = GND;
    assign APBS_PADDR[23] = GND;
    assign APBS_PADDR[22] = GND;
    assign APBS_PADDR[21] = GND;
    assign APBS_PADDR[20] = GND;
    assign APBS_PADDR[19] = GND;
    assign APBS_PADDR[18] = GND;
    assign APBS_PADDR[17] = GND;
    assign APBS_PADDR[16] = GND;
    assign APBS_PADDR[15] = GND;
    assign APBS_PADDR[14] = GND;
    assign APBS_PADDR[13] = GND;
    assign APBS_PADDR[12] = GND;
    assign APBS_PADDR[11] = GND;
    assign APBS_PADDR[10] = GND;
    assign APBS_PADDR[9] = GND;
    assign APBS_PADDR[8] = GND;
    assign APBS_PADDR[7] = GND;
    assign APBS_PADDR[6] = GND;
    assign APBS_PADDR[1] = GND;
    assign APBS_PADDR[0] = GND;
    assign APBS_PWDATA[31] = GND;
    assign APBS_PWDATA[30] = GND;
    assign APBS_PWDATA[29] = GND;
    assign APBS_PWDATA[28] = GND;
    assign APBS_PWDATA[27] = GND;
    assign APBS_PWDATA[26] = GND;
    assign APBS_PWDATA[25] = GND;
    assign APBS_PWDATA[24] = GND;
    assign APBS_PWDATA[23] = GND;
    assign APBS_PWDATA[22] = GND;
    assign APBS_PWDATA[21] = GND;
    assign APBS_PWDATA[20] = GND;
    assign APBS_PWDATA[19] = GND;
    assign APBS_PWDATA[18] = GND;
    assign APBS_PWDATA[17] = GND;
    assign APBS_PWDATA[16] = GND;
    assign APBS_PWDATA[15] = GND;
    assign APBS_PWDATA[14] = GND;
    assign APBS_PWDATA[13] = GND;
    assign APBS_PWDATA[12] = GND;
    assign APBS_PWDATA[11] = GND;
    assign APBS_PWDATA[10] = GND;
    assign APBS_PWDATA[9] = GND;
    assign APBS_PWDATA[8] = GND;
    assign APBS_PWDATA[7] = GND;
    assign APBS_PWDATA[6] = GND;
    assign APBS_PWDATA[5] = GND;
    assign APBS_PWDATA[4] = GND;
    assign APBS_PWDATA[3] = GND;
    assign APBS_PWDATA[1] = GND;
    
    SLE \dsn_1[101]  (.D(dsn_8_Z[101]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[101]));
    SLE \dsn_1[74]  (.D(dsn_8_Z[74]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[74]));
    SLE \state[0]  (.D(state_ns_1_0__N_36_i), .CLK(clk), .EN(VCC), 
        .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        state_Z[0]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[22]  (.A(apb_read_data[22]), .B(
        dsn[22]), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_Z[22]));
    CFG2 #( .INIT(4'h8) )  \error_code_9[4]  (.A(un1_state_Z), .B(
        error_code[4]), .Y(error_code_9_Z[4]));
    SLE \error_code_1[4]  (.D(error_code_9_Z[4]), .CLK(clk), .EN(VCC), 
        .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        error_code[4]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[81]  (.A(apb_read_data[17]), .B(
        dsn[81]), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_Z[81]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[27]  (.A(apb_read_data[27]), .B(
        dsn[27]), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_Z[27]));
    SLE \dsn_1[21]  (.D(dsn_8_Z[21]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[21]));
    SLE \received_words[0]  (.D(N_379_i), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        received_words_Z[0]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[23]  (.A(apb_read_data[23]), .B(
        dsn[23]), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_Z[23]));
    SLE \poll_count[19]  (.D(poll_count_s[19]), .CLK(clk), .EN(
        poll_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(poll_count_Z[19]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[58]  (.A(apb_read_data[26]), .B(
        dsn[58]), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_Z[58]));
    SLE \dsn_1[41]  (.D(dsn_8[41]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[41]));
    ARI1 #( .INIT(20'h48800) )  \poll_count_cry[14]  (.A(VCC), .B(
        poll_count_cry_cy_Y[0]), .C(poll_count_Z[14]), .D(GND), .FCI(
        poll_count_cry_Z[13]), .S(poll_count_s[14]), .Y(
        poll_count_cry_Y[14]), .FCO(poll_count_cry_Z[14]));
    SLE \dsn_1[10]  (.D(dsn_8[10]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[10]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[25]  (.A(apb_read_data[25]), .B(
        dsn[25]), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_Z[25]));
    SLE \dsn_1[91]  (.D(dsn_8_Z[91]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[91]));
    ARI1 #( .INIT(20'h48800) )  \poll_count_cry[10]  (.A(VCC), .B(
        poll_count_cry_cy_Y[0]), .C(poll_count_Z[10]), .D(GND), .FCI(
        poll_count_cry_Z[9]), .S(poll_count_s[10]), .Y(
        poll_count_cry_Y[10]), .FCO(poll_count_cry_Z[10]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[61]  (.A(apb_read_data[29]), .B(
        dsn[61]), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_Z[61]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[5]  (.A(apb_read_data[5]), .B(
        dsn[5]), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_Z[5]));
    SLE \dsn_1[4]  (.D(dsn_8[4]), .CLK(clk), .EN(VCC), .ALn(dff_arst), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[4]));
    CFG4 #( .INIT(16'h001B) )  \state_ns_1_0_.m34_1_0  (.A(un19_li[0]), 
        .B(state_ns_1_0__N_7), .C(state_ns_1_0__N_33), .D(un19_li[2]), 
        .Y(state_ns_1_0__N_35_1));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[42]  (.A(apb_read_data[10]), .B(
        dsn[42]), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_Z[42]));
    SLE \dsn_1[50]  (.D(dsn_8[50]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[50]));
    SLE \dsn_1[31]  (.D(dsn_8_Z[31]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[31]));
    ARI1 #( .INIT(20'h48800) )  \poll_count_cry[15]  (.A(VCC), .B(
        poll_count_cry_cy_Y[0]), .C(poll_count_Z[15]), .D(GND), .FCI(
        poll_count_cry_Z[14]), .S(poll_count_s[15]), .Y(
        poll_count_cry_Y[15]), .FCO(poll_count_cry_Z[15]));
    SLE \service_status_1[1]  (.D(service_status_5[1]), .CLK(clk), .EN(
        VCC), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND)
        , .Q(service_status[1]));
    SLE \dsn_1[60]  (.D(dsn_8_Z[60]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[60]));
    SLE \dsn_1[1]  (.D(dsn_8[1]), .CLK(clk), .EN(VCC), .ALn(dff_arst), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[1]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[94]  (.A(apb_read_data[30]), .B(
        dsn[94]), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_Z[94]));
    CFG2 #( .INIT(4'h2) )  \state_ns_1_0_.m34_2_0  (.A(un19_li[2]), .B(
        state_Z[1]), .Y(state_ns_1_0__N_35_2));
    ARI1 #( .INIT(20'h48800) )  \poll_count_cry[20]  (.A(VCC), .B(
        poll_count_cry_cy_Y[0]), .C(poll_count_Z[20]), .D(GND), .FCI(
        poll_count_cry_Z[19]), .S(poll_count_s[20]), .Y(
        poll_count_cry_Y[20]), .FCO(poll_count_cry_Z[20]));
    SLE \dsn_1[106]  (.D(dsn_8_Z[106]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[106]));
    ARI1 #( .INIT(20'h48800) )  \poll_count_cry[19]  (.A(VCC), .B(
        poll_count_cry_cy_Y[0]), .C(poll_count_Z[19]), .D(GND), .FCI(
        poll_count_cry_Z[18]), .S(poll_count_s[19]), .Y(
        poll_count_cry_Y[19]), .FCO(poll_count_cry_Z[19]));
    SLE \service_status_1[2]  (.D(service_status_5[2]), .CLK(clk), .EN(
        VCC), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND)
        , .Q(service_status[2]));
    SLE \dsn_1[122]  (.D(dsn_8_Z[122]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[122]));
    SLE \dsn_1[112]  (.D(dsn_8_Z[112]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[112]));
    CFG1 #( .INIT(2'h1) )  \apb_req_addr_RNO[3]  (.A(un19_li[0]), .Y(
        un19_li_i_0[0]));
    CFG4 #( .INIT(16'h44F0) )  \state_ns_1_0_.m5  (.A(busy14), .B(
        apb_done), .C(busy7_Z), .D(state_Z[1]), .Y(state_ns_1_0__N_6));
    SLE \poll_count[1]  (.D(poll_count_s[1]), .CLK(clk), .EN(
        poll_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(poll_count_Z[1]));
    SLE \dsn_1[71]  (.D(dsn_8_Z[71]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[71]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[107]  (.A(apb_read_data[11]), .B(
        dsn[107]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[107]));
    SLE \stage[2]  (.D(stage_ns[2]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        stage_Z[2]));
    SLE \dsn_1[80]  (.D(dsn_8_Z[80]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[80]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[37]  (.A(apb_read_data[5]), .B(
        dsn[37]), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_Z[37]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[125]  (.A(apb_read_data[29]), .B(
        dsn[125]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[125]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[115]  (.A(apb_read_data[19]), .B(
        dsn[115]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[115]));
    SLE \dsn_1[19]  (.D(dsn_8_Z[19]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[19]));
    SLE \dsn_1[3]  (.D(dsn_8[3]), .CLK(clk), .EN(VCC), .ALn(dff_arst), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[3]));
    SLE \stage[1]  (.D(stage_ns[1]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        stage_Z[1]));
    CFG4 #( .INIT(16'h222E) )  \state_ns_1_0_.N_36_i  (.A(
        state_ns_1_0__N_6), .B(state_Z[0]), .C(state_ns_1_0__N_35_1), 
        .D(state_ns_1_0__N_35_2), .Y(state_ns_1_0__N_36_i));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[54]  (.A(apb_read_data[22]), .B(
        dsn[54]), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_Z[54]));
    SLE \dsn_1[59]  (.D(dsn_8_Z[59]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[59]));
    SLE \apb_req_wdata[0]  (.D(stage_Z[3]), .CLK(clk), .EN(state_74_d), 
        .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        apb_req_wdata_Z[0]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[35]  (.A(apb_read_data[3]), .B(
        dsn[35]), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_Z[35]));
    SLE \dsn_1[69]  (.D(dsn_8_Z[69]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[69]));
    SLE \dsn_1[7]  (.D(dsn_8[7]), .CLK(clk), .EN(VCC), .ALn(dff_arst), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[7]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[79]  (.A(apb_read_data[15]), .B(
        dsn[79]), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_Z[79]));
    ARI1 #( .INIT(20'h48800) )  \poll_count_cry[0]  (.A(VCC), .B(
        poll_count_cry_cy_Y[0]), .C(poll_count_Z[0]), .D(GND), .FCI(
        poll_count_cry_cy), .S(poll_count_s[0]), .Y(
        poll_count_cry_Y[0]), .FCO(poll_count_cry_Z[0]));
    SLE fail_1 (.D(fail_8), .CLK(clk), .EN(VCC), .ALn(dff_arst), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(fail));
    ARI1 #( .INIT(20'h48800) )  \poll_count_cry[2]  (.A(VCC), .B(
        poll_count_cry_cy_Y[0]), .C(poll_count_Z[2]), .D(GND), .FCI(
        poll_count_cry_Z[1]), .S(poll_count_s[2]), .Y(
        poll_count_cry_Y[2]), .FCO(poll_count_cry_Z[2]));
    SLE \poll_count[4]  (.D(poll_count_s[4]), .CLK(clk), .EN(
        poll_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(poll_count_Z[4]));
    CFG3 #( .INIT(8'hE2) )  \error_code_9[3]  (.A(done_0_sqmuxa), .B(
        un1_state_Z), .C(error_code[3]), .Y(error_code_9_Z[3]));
    SLE \poll_count[3]  (.D(poll_count_s[3]), .CLK(clk), .EN(
        poll_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(poll_count_Z[3]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[91]  (.A(apb_read_data[27]), .B(
        dsn[91]), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_Z[91]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[80]  (.A(apb_read_data[16]), .B(
        dsn[80]), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_Z[80]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[28]  (.A(apb_read_data[28]), .B(
        dsn[28]), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_Z[28]));
    SLE \dsn_1[20]  (.D(dsn_8_Z[20]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[20]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[118]  (.A(apb_read_data[22]), .B(
        dsn[118]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[118]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[36]  (.A(apb_read_data[4]), .B(
        dsn[36]), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_Z[36]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[119]  (.A(apb_read_data[23]), .B(
        dsn[119]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[119]));
    SLE \dsn_1[109]  (.D(dsn_8[109]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[109]));
    SLE \dsn_1[89]  (.D(dsn_8_Z[89]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[89]));
    SLE \dsn_1[120]  (.D(dsn_8_Z[120]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[120]));
    SLE \dsn_1[110]  (.D(dsn_8_Z[110]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[110]));
    SLE \dsn_1[40]  (.D(dsn_8[40]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[40]));
    SLE \dsn_1[124]  (.D(dsn_8_Z[124]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[124]));
    SLE \dsn_1[114]  (.D(dsn_8_Z[114]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[114]));
    SLE \poll_count[17]  (.D(poll_count_s[17]), .CLK(clk), .EN(
        poll_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(poll_count_Z[17]));
    CFG2 #( .INIT(4'h8) )  error_code_0_sqmuxa_1 (.A(
        un1_apb_req_addr23_2_i), .B(state_d_li_i_0[3]), .Y(
        error_code_0_sqmuxa_1_Z));
    ARI1 #( .INIT(20'h48800) )  \poll_count_cry[6]  (.A(VCC), .B(
        poll_count_cry_cy_Y[0]), .C(poll_count_Z[6]), .D(GND), .FCI(
        poll_count_cry_Z[5]), .S(poll_count_s[6]), .Y(
        poll_count_cry_Y[6]), .FCO(poll_count_cry_Z[6]));
    ARI1 #( .INIT(20'h48800) )  \poll_count_cry[7]  (.A(VCC), .B(
        poll_count_cry_cy_Y[0]), .C(poll_count_Z[7]), .D(GND), .FCI(
        poll_count_cry_Z[6]), .S(poll_count_s[7]), .Y(
        poll_count_cry_Y[7]), .FCO(poll_count_cry_Z[7]));
    SLE \dsn_1[90]  (.D(dsn_8_Z[90]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[90]));
    SLE \dsn_1[121]  (.D(dsn_8_Z[121]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[121]));
    SLE \dsn_1[111]  (.D(dsn_8_Z[111]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[111]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[60]  (.A(apb_read_data[28]), .B(
        dsn[60]), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_Z[60]));
    ARI1 #( .INIT(20'h48800) )  \poll_count_cry[18]  (.A(VCC), .B(
        poll_count_cry_cy_Y[0]), .C(poll_count_Z[18]), .D(GND), .FCI(
        poll_count_cry_Z[17]), .S(poll_count_s[18]), .Y(
        poll_count_cry_Y[18]), .FCO(poll_count_cry_Z[18]));
    SLE \poll_count[10]  (.D(poll_count_s[10]), .CLK(clk), .EN(
        poll_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(poll_count_Z[10]));
    SLE \apb_req_addr[3]  (.D(un19_li_i_0[0]), .CLK(clk), .EN(
        state_74_d), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(apb_req_addr_Z[3]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[122]  (.A(apb_read_data[26]), .B(
        dsn[122]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[122]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[112]  (.A(apb_read_data[16]), .B(
        dsn[112]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[112]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[48]  (.A(apb_read_data[16]), .B(
        dsn[48]), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_Z[48]));
    SLE \dsn_1[30]  (.D(dsn_8_Z[30]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[30]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[51]  (.A(apb_read_data[19]), .B(
        dsn[51]), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_Z[51]));
    ARI1 #( .INIT(20'h48800) )  \poll_count_cry[12]  (.A(VCC), .B(
        poll_count_cry_cy_Y[0]), .C(poll_count_Z[12]), .D(GND), .FCI(
        poll_count_cry_Z[11]), .S(poll_count_s[12]), .Y(
        poll_count_cry_Y[12]), .FCO(poll_count_cry_Z[12]));
    SLE \dsn_1[107]  (.D(dsn_8_Z[107]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[107]));
    CFG2 #( .INIT(4'h1) )  \error_code_cnst_i_a2_0[2]  (.A(
        error_code_4_sqmuxa), .B(error_code_1_sqmuxa_1), .Y(
        error_code_cnst_i_a2_0_Z[2]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[106]  (.A(apb_read_data[10]), .B(
        dsn[106]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[106]));
    SLE apb_req (.D(state_74_d), .CLK(clk), .EN(VCC), .ALn(dff_arst), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(u_master_request)
        );
    SLE apb_req_write (.D(un19_li[2]), .CLK(clk), .EN(state_74_d), 
        .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        apb_req_write_Z));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[89]  (.A(apb_read_data[25]), .B(
        dsn[89]), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_Z[89]));
    SLE \dsn_1[29]  (.D(dsn_8_Z[29]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[29]));
    SLE \dsn_1[12]  (.D(dsn_8[12]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[12]));
    SLE \service_status_1[15]  (.D(service_status_5[15]), .CLK(clk), 
        .EN(VCC), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(
        GND), .Q(service_status[15]));
    ARI1 #( .INIT(20'h48800) )  \poll_count_cry[11]  (.A(VCC), .B(
        poll_count_cry_cy_Y[0]), .C(poll_count_Z[11]), .D(GND), .FCI(
        poll_count_cry_Z[10]), .S(poll_count_s[11]), .Y(
        poll_count_cry_Y[11]), .FCO(poll_count_cry_Z[11]));
    ARI1 #( .INIT(20'h48800) )  \poll_count_cry[4]  (.A(VCC), .B(
        poll_count_cry_cy_Y[0]), .C(poll_count_Z[4]), .D(GND), .FCI(
        poll_count_cry_Z[3]), .S(poll_count_s[4]), .Y(
        poll_count_cry_Y[4]), .FCO(poll_count_cry_Z[4]));
    SLE \dsn_1[70]  (.D(dsn_8[70]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[70]));
    SLE \dsn_1[17]  (.D(dsn_8_Z[17]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[17]));
    SLE \dsn_1[13]  (.D(dsn_8[13]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[13]));
    SLE \dsn_1[49]  (.D(dsn_8_Z[49]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[49]));
    SLE \dsn_1[52]  (.D(dsn_8_Z[52]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[52]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[38]  (.A(apb_read_data[6]), .B(
        dsn[38]), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_Z[38]));
    SLE \error_code_1[0]  (.D(error_code_9_Z[0]), .CLK(clk), .EN(VCC), 
        .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        error_code[0]));
    SLE \dsn_1[57]  (.D(dsn_8_Z[57]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[57]));
    SLE \dsn_1[53]  (.D(dsn_8_Z[53]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[53]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[24]  (.A(apb_read_data[24]), .B(
        dsn[24]), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_Z[24]));
    ARI1 #( .INIT(20'h48800) )  \poll_count_cry[21]  (.A(VCC), .B(
        poll_count_cry_cy_Y[0]), .C(poll_count_Z[21]), .D(GND), .FCI(
        poll_count_cry_Z[20]), .S(poll_count_s[21]), .Y(
        poll_count_cry_Y[21]), .FCO(poll_count_cry_Z[21]));
    SLE \dsn_1[2]  (.D(dsn_8[2]), .CLK(clk), .EN(VCC), .ALn(dff_arst), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[2]));
    SLE \dsn_1[99]  (.D(dsn_8_Z[99]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[99]));
    SLE \dsn_1[62]  (.D(dsn_8_Z[62]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[62]));
    ARI1 #( .INIT(20'h48800) )  \poll_count_cry[8]  (.A(VCC), .B(
        poll_count_cry_cy_Y[0]), .C(poll_count_Z[8]), .D(GND), .FCI(
        poll_count_cry_Z[7]), .S(poll_count_s[8]), .Y(
        poll_count_cry_Y[8]), .FCO(poll_count_cry_Z[8]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[69]  (.A(apb_read_data[5]), .B(
        dsn[69]), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_Z[69]));
    SLE \stage[0]  (.D(stage_ns[0]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(GND), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        stage_Z[0]));
    SLE \dsn_1[67]  (.D(dsn_8_Z[67]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[67]));
    SLE \dsn_1[15]  (.D(dsn_8[15]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[15]));
    SLE \apb_req_addr[2]  (.D(N_437_i), .CLK(clk), .EN(state_74_d), 
        .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        apb_req_addr_Z[2]));
    SLE \dsn_1[63]  (.D(dsn_8_Z[63]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[63]));
    SLE \dsn_1[126]  (.D(dsn_8_Z[126]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[126]));
    SLE \dsn_1[116]  (.D(dsn_8_Z[116]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[116]));
    CFG4 #( .INIT(16'h07F0) )  \state_ns_1_0_.m37  (.A(apb_done), .B(
        busy14), .C(state_Z[0]), .D(state_Z[1]), .Y(state_ns[1]));
    SLE \dsn_1[39]  (.D(dsn_8_Z[39]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[39]));
    CFG4 #( .INIT(16'h8000) )  \state_ns_1_0_.m13_e_3  (.A(
        poll_count_Z[5]), .B(poll_count_Z[4]), .C(poll_count_Z[3]), .D(
        poll_count_Z[2]), .Y(state_ns_1_0__m13_e_3));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[73]  (.A(apb_read_data[9]), .B(
        dsn[73]), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_Z[73]));
    SLE \service_status_1[12]  (.D(service_status_5_Z[12]), .CLK(clk), 
        .EN(VCC), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(
        GND), .Q(service_status[12]));
    SLE \poll_count[0]  (.D(poll_count_s[0]), .CLK(clk), .EN(
        poll_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(poll_count_Z[0]));
    SLE \dsn_1[55]  (.D(dsn_8_Z[55]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[55]));
    SLE \dsn_1[105]  (.D(dsn_8_Z[105]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[105]));
    SLE \poll_count[11]  (.D(poll_count_s[11]), .CLK(clk), .EN(
        poll_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(poll_count_Z[11]));
    GND GND_Z (.Y(GND));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[127]  (.A(apb_read_data[31]), .B(
        dsn[127]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[127]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[124]  (.A(apb_read_data[28]), .B(
        dsn[124]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[124]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[117]  (.A(apb_read_data[21]), .B(
        dsn[117]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[117]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[114]  (.A(apb_read_data[18]), .B(
        dsn[114]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[114]));
    ARI1 #( .INIT(20'h48800) )  \poll_count_cry[9]  (.A(VCC), .B(
        poll_count_cry_cy_Y[0]), .C(poll_count_Z[9]), .D(GND), .FCI(
        poll_count_cry_Z[8]), .S(poll_count_s[9]), .Y(
        poll_count_cry_Y[9]), .FCO(poll_count_cry_Z[9]));
    SLE \dsn_1[65]  (.D(dsn_8[65]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[65]));
    SLE \dsn_1[82]  (.D(dsn_8_Z[82]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[82]));
    SLE \service_status_1[10]  (.D(service_status_5[10]), .CLK(clk), 
        .EN(VCC), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(
        GND), .Q(service_status[10]));
    VCC VCC_Z (.Y(VCC));
    SLE \dsn_1[87]  (.D(dsn_8_Z[87]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[87]));
    SLE \dsn_1[16]  (.D(dsn_8_Z[16]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[16]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[75]  (.A(apb_read_data[11]), .B(
        dsn[75]), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_Z[75]));
    SLE \dsn_1[83]  (.D(dsn_8_Z[83]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[83]));
    SLE \dsn_1[79]  (.D(dsn_8_Z[79]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[79]));
    SLE \received_words[1]  (.D(N_381_i), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        received_words_Z[1]));
    SLE \service_status_1[4]  (.D(service_status_5_Z[4]), .CLK(clk), 
        .EN(VCC), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(
        GND), .Q(service_status[4]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[90]  (.A(apb_read_data[26]), .B(
        dsn[90]), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_Z[90]));
    SLE \dsn_1[56]  (.D(dsn_8_Z[56]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[56]));
    SLE \stage[6]  (.D(N_492_i), .CLK(clk), .EN(VCC), .ALn(dff_arst), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(stage_Z[6]));
    CFG4 #( .INIT(16'h00CA) )  \service_status_5[5]  (.A(
        service_status[5]), .B(apb_read_data[5]), .C(state_10_sqmuxa), 
        .D(N_500_i), .Y(service_status_5_Z[5]));
    SLE \apb_req_wdata[2]  (.D(stage_Z[1]), .CLK(clk), .EN(state_74_d), 
        .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        apb_req_wdata_Z[2]));
    SLE \poll_count[20]  (.D(poll_count_s[20]), .CLK(clk), .EN(
        poll_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(poll_count_Z[20]));
    SLE \dsn_1[85]  (.D(dsn_8_Z[85]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[85]));
    SLE \dsn_1[66]  (.D(dsn_8[66]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[66]));
    CFG2 #( .INIT(4'h8) )  \error_code_9[6]  (.A(un1_state_Z), .B(
        error_code[6]), .Y(error_code_9_Z[6]));
    
        snvm_apb3_master_40000000_0s_1s_18446744073709551614s_18446744073709551615s_Z2 
        u_master (.poll_count({poll_count_Z[22], poll_count_Z[21], 
        poll_count_Z[20], poll_count_Z[19], poll_count_Z[18], 
        poll_count_Z[17], poll_count_Z[16], poll_count_Z[15], 
        poll_count_Z[14], poll_count_Z[13], poll_count_Z[12], 
        poll_count_Z[11], poll_count_Z[10], poll_count_Z[9], 
        poll_count_Z[8], poll_count_Z[7], poll_count_Z[6], N_1030, 
        N_1029, N_1028, N_1027, poll_count_Z[1], poll_count_Z[0]}), 
        .stage_ns_0(stage_ns[0]), .stage_ns_5(stage_ns[5]), 
        .stage_ns_3(stage_ns[3]), .stage_ns_2(stage_ns[2]), 
        .stage_ns_1(stage_ns[1]), .stage_ns_7(stage_ns[7]), .stage({
        stage_Z[7], stage_Z[6], stage_Z[5], stage_Z[4], stage_Z[3], 
        stage_Z[2], stage_Z[1], stage_Z[0]}), .dsn_8_50(dsn_8[50]), 
        .dsn_8_18(dsn_8[18]), .dsn_8_26(dsn_8[26]), .dsn_8_41(
        dsn_8[41]), .dsn_8_14(dsn_8[14]), .dsn_8_32(dsn_8[32]), 
        .dsn_8_0(dsn_8[0]), .dsn_8_15(dsn_8[15]), .dsn_8_2(dsn_8[2]), 
        .dsn_8_1(dsn_8[1]), .dsn_8_34(dsn_8[34]), .dsn_8_33(dsn_8[33]), 
        .dsn_8_66(dsn_8[66]), .dsn_8_65(dsn_8[65]), .dsn_8_13(
        dsn_8[13]), .dsn_8_12(dsn_8[12]), .dsn_8_11(dsn_8[11]), 
        .dsn_8_10(dsn_8[10]), .dsn_8_9(dsn_8[9]), .dsn_8_8(dsn_8[8]), 
        .dsn_8_7(dsn_8[7]), .dsn_8_6(dsn_8[6]), .dsn_8_4(dsn_8[4]), 
        .dsn_8_3(dsn_8[3]), .dsn_8_47(dsn_8[47]), .dsn_8_46(dsn_8[46]), 
        .dsn_8_45(dsn_8[45]), .dsn_8_44(dsn_8[44]), .dsn_8_43(
        dsn_8[43]), .dsn_8_40(dsn_8[40]), .dsn_8_77(dsn_8[77]), 
        .dsn_8_72(dsn_8[72]), .dsn_8_70(dsn_8[70]), .dsn_8_64(
        dsn_8[64]), .dsn_8_109(dsn_8[109]), .dsn_8_104(dsn_8[104]), 
        .dsn_8_102(dsn_8[102]), .dsn_8_96(dsn_8[96]), .dsn_50(dsn[50]), 
        .dsn_18(dsn[18]), .dsn_26(dsn[26]), .dsn_41(dsn[41]), .dsn_14(
        dsn[14]), .dsn_32(dsn[32]), .dsn_0(dsn[0]), .dsn_15(dsn[15]), 
        .dsn_2(dsn[2]), .dsn_1(dsn[1]), .dsn_34(dsn[34]), .dsn_33(
        dsn[33]), .dsn_66(dsn[66]), .dsn_65(dsn[65]), .dsn_13(dsn[13]), 
        .dsn_12(dsn[12]), .dsn_11(dsn[11]), .dsn_10(dsn[10]), .dsn_9(
        dsn[9]), .dsn_8_d0(dsn[8]), .dsn_7(dsn[7]), .dsn_6(dsn[6]), 
        .dsn_4(dsn[4]), .dsn_3(dsn[3]), .dsn_47(dsn[47]), .dsn_46(
        dsn[46]), .dsn_45(dsn[45]), .dsn_44(dsn[44]), .dsn_43(dsn[43]), 
        .dsn_40(dsn[40]), .dsn_77(dsn[77]), .dsn_72(dsn[72]), .dsn_70(
        dsn[70]), .dsn_64(dsn[64]), .dsn_109(dsn[109]), .dsn_104(
        dsn[104]), .dsn_102(dsn[102]), .dsn_96(dsn[96]), 
        .service_status_5_15(service_status_5[15]), 
        .service_status_5_3(service_status_5[3]), .service_status_5_9(
        service_status_5[9]), .service_status_5_11(
        service_status_5[11]), .service_status_5_10(
        service_status_5[10]), .service_status_5_6(service_status_5[6])
        , .service_status_5_2(service_status_5[2]), 
        .service_status_5_1(service_status_5[1]), .service_status_5_13(
        service_status_5[13]), .service_status_5_8(service_status_5[8])
        , .service_status_5_0(service_status_5[0]), .service_status_15(
        service_status[15]), .service_status_3(service_status[3]), 
        .service_status_9(service_status[9]), .service_status_11(
        service_status[11]), .service_status_10(service_status[10]), 
        .service_status_6(service_status[6]), .service_status_2(
        service_status[2]), .service_status_1(service_status[1]), 
        .service_status_13(service_status[13]), .service_status_8(
        service_status[8]), .service_status_0(service_status[0]), 
        .un19_li_0(un19_li[0]), .un19_li_2(un19_li[2]), .un19_i_0(
        un19_i[1]), .state_d_li_i_0_0(state_d_li_i_0[3]), .state_0({
        state_Z[1], state_Z[0]}), .received_words({received_words_Z[2], 
        received_words_Z[1], received_words_Z[0]}), .apb_req_addr({
        apb_req_addr_Z[5], apb_req_addr_Z[4], apb_req_addr_Z[3], 
        apb_req_addr_Z[2]}), .APBS_PADDR({APBS_PADDR[5], APBS_PADDR[4], 
        APBS_PADDR[3], APBS_PADDR[2]}), .APBS_PRDATA({APBS_PRDATA[31], 
        APBS_PRDATA[30], APBS_PRDATA[29], APBS_PRDATA[28], 
        APBS_PRDATA[27], APBS_PRDATA[26], APBS_PRDATA[25], 
        APBS_PRDATA[24], APBS_PRDATA[23], APBS_PRDATA[22], 
        APBS_PRDATA[21], APBS_PRDATA[20], APBS_PRDATA[19], 
        APBS_PRDATA[18], APBS_PRDATA[17], APBS_PRDATA[16], 
        APBS_PRDATA[15], APBS_PRDATA[14], APBS_PRDATA[13], 
        APBS_PRDATA[12], APBS_PRDATA[11], APBS_PRDATA[10], 
        APBS_PRDATA[9], APBS_PRDATA[8], APBS_PRDATA[7], APBS_PRDATA[6], 
        APBS_PRDATA[5], APBS_PRDATA[4], APBS_PRDATA[3], APBS_PRDATA[2], 
        APBS_PRDATA[1], APBS_PRDATA[0]}), .apb_read_data({
        apb_read_data[31], apb_read_data[30], apb_read_data[29], 
        apb_read_data[28], apb_read_data[27], apb_read_data[26], 
        apb_read_data[25], apb_read_data[24], apb_read_data[23], 
        apb_read_data[22], apb_read_data[21], apb_read_data[20], 
        apb_read_data[19], apb_read_data[18], apb_read_data[17], 
        apb_read_data[16], apb_read_data[15], apb_read_data[14], 
        N_1032, apb_read_data[12], apb_read_data[11], 
        apb_read_data[10], apb_read_data[9], N_1031, apb_read_data[7], 
        apb_read_data[6], apb_read_data[5], apb_read_data[4], 
        apb_read_data[3], apb_read_data[2], apb_read_data[1], 
        apb_read_data[0]}), .apb_req_wdata_0(apb_req_wdata_Z[0]), 
        .apb_req_wdata_2(apb_req_wdata_Z[2]), .APBS_PWDATA_0(
        APBS_PWDATA[0]), .APBS_PWDATA_2(APBS_PWDATA[2]), .state({
        u_master_state[1], u_master_state[0]}), 
        .error_code_2_sqmuxa_1_1z(error_code_2_sqmuxa_1), .poll_counte(
        poll_counte), .un1_poll_countlt22(un1_poll_countlt22), 
        .N_489_i(N_489_i), .un1_service_status_0_sqmuxa_8_1z(
        un1_service_status_0_sqmuxa_8), .N_492_i(N_492_i), 
        .pass_1_sqmuxa_1z(pass_1_sqmuxa), .error_code_4_sqmuxa_1z(
        error_code_4_sqmuxa), .N_381_i(N_381_i), .N_383_i(N_383_i), 
        .N_379_i(N_379_i), .APBS_PREADY(APBS_PREADY), .fail_8(fail_8), 
        .fail_1_sqmuxa(fail_1_sqmuxa_Z), .fail(fail), .m13_e_3(
        state_ns_1_0__m13_e_3), .N_437_i_1z(N_437_i), .N_435_i(N_435_i)
        , .N_436_i(N_436_i), .error_code_1_sqmuxa_1(
        error_code_1_sqmuxa_1), .dsn_1_sqmuxa_5(dsn_1_sqmuxa_5), 
        .dsn_1_sqmuxa_1(dsn_1_sqmuxa_1), .request(u_master_request), 
        .busy_7(busy_7), .busy(busy), .N_501(N_501), .N_204_i(N_204_i), 
        .state_10_sqmuxa(state_10_sqmuxa), .N_396_i(N_396_i), .busy7(
        busy7_Z), .N_16_i(APBS_PSEL), .APBS_PENABLE(APBS_PENABLE), 
        .un1_done_0_sqmuxa_1z(un1_done_0_sqmuxa), .state_74_d(
        state_74_d), .N_407(N_407), .un1_apb_req_addr23_2_i(
        un1_apb_req_addr23_2_i), .un1_service_status_0_sqmuxa_10_1z(
        un1_service_status_0_sqmuxa_10), .N_500_i(N_500_i), 
        .done_0_sqmuxa(done_0_sqmuxa), .dsn_1_sqmuxa_3(dsn_1_sqmuxa_3), 
        .dsn_1_sqmuxa_7(dsn_1_sqmuxa_7), .busy14(busy14), 
        .apb_req_write(apb_req_write_Z), .APBS_PWRITE(APBS_PWRITE), 
        .apb_done(apb_done), .clk(clk), .dff_arst(dff_arst));
    SLE \service_status_1[9]  (.D(service_status_5[9]), .CLK(clk), .EN(
        VCC), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND)
        , .Q(service_status[9]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[76]  (.A(apb_read_data[12]), .B(
        dsn[76]), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_Z[76]));
    SLE busy_1 (.D(busy_7), .CLK(clk), .EN(VCC), .ALn(dff_arst), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(busy));
    SLE \poll_count[13]  (.D(poll_count_s[13]), .CLK(clk), .EN(
        poll_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(poll_count_Z[13]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[21]  (.A(apb_read_data[21]), .B(
        dsn[21]), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_Z[21]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[19]  (.A(apb_read_data[19]), .B(
        dsn[19]), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_Z[19]));
    SLE \dsn_1[5]  (.D(dsn_8_Z[5]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[5]));
    SLE \service_status_1[14]  (.D(service_status_5_Z[14]), .CLK(clk), 
        .EN(VCC), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(
        GND), .Q(service_status[14]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[103]  (.A(apb_read_data[7]), .B(
        dsn[103]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[103]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[82]  (.A(apb_read_data[18]), .B(
        dsn[82]), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_Z[82]));
    SLE \dsn_1[22]  (.D(dsn_8_Z[22]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[22]));
    CFG4 #( .INIT(16'h00CA) )  \service_status_5[7]  (.A(
        service_status[7]), .B(apb_read_data[7]), .C(state_10_sqmuxa), 
        .D(N_500_i), .Y(service_status_5_Z[7]));
    SLE \received_words[2]  (.D(N_383_i), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        received_words_Z[2]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[87]  (.A(apb_read_data[23]), .B(
        dsn[87]), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_Z[87]));
    SLE \dsn_1[27]  (.D(dsn_8_Z[27]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[27]));
    CFG2 #( .INIT(4'h4) )  fail_1_sqmuxa (.A(un1_apb_req_addr23_2_i), 
        .B(state_d_li_i_0[3]), .Y(fail_1_sqmuxa_Z));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[83]  (.A(apb_read_data[19]), .B(
        dsn[83]), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_Z[83]));
    SLE \dsn_1[23]  (.D(dsn_8_Z[23]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[23]));
    SLE \dsn_1[86]  (.D(dsn_8_Z[86]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[86]));
    SLE \dsn_1[119]  (.D(dsn_8_Z[119]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[119]));
    SLE \service_status_1[0]  (.D(service_status_5[0]), .CLK(clk), .EN(
        VCC), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND)
        , .Q(service_status[0]));
    SLE \dsn_1[42]  (.D(dsn_8_Z[42]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[42]));
    SLE \dsn_1[6]  (.D(dsn_8[6]), .CLK(clk), .EN(VCC), .ALn(dff_arst), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[6]));
    SLE \dsn_1[47]  (.D(dsn_8[47]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[47]));
    SLE \dsn_1[43]  (.D(dsn_8[43]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[43]));
    SLE \error_code_1[2]  (.D(error_code_9_Z[2]), .CLK(clk), .EN(VCC), 
        .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        error_code[2]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[99]  (.A(apb_read_data[3]), .B(
        dsn[99]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[99]));
    SLE \stage[4]  (.D(N_489_i), .CLK(clk), .EN(VCC), .ALn(dff_arst), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(stage_Z[4]));
    SLE \dsn_1[18]  (.D(dsn_8[18]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[18]));
    SLE \service_status_1[13]  (.D(service_status_5[13]), .CLK(clk), 
        .EN(VCC), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(
        GND), .Q(service_status[13]));
    SLE \dsn_1[92]  (.D(dsn_8_Z[92]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[92]));
    CFG2 #( .INIT(4'h8) )  \state_ns_1_0_.m6  (.A(un19_i[1]), .B(
        state_Z[1]), .Y(state_ns_1_0__N_7));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[62]  (.A(apb_read_data[30]), .B(
        dsn[62]), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_Z[62]));
    SLE \service_status_1[3]  (.D(service_status_5[3]), .CLK(clk), .EN(
        VCC), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND)
        , .Q(service_status[3]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[85]  (.A(apb_read_data[21]), .B(
        dsn[85]), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_Z[85]));
    SLE \dsn_1[97]  (.D(dsn_8_Z[97]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[97]));
    SLE \dsn_1[25]  (.D(dsn_8_Z[25]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[25]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[67]  (.A(apb_read_data[3]), .B(
        dsn[67]), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_Z[67]));
    SLE \dsn_1[93]  (.D(dsn_8_Z[93]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[93]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[63]  (.A(apb_read_data[31]), .B(
        dsn[63]), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_Z[63]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[100]  (.A(apb_read_data[4]), .B(
        dsn[100]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[100]));
    SLE \poll_count[12]  (.D(poll_count_s[12]), .CLK(clk), .EN(
        poll_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(poll_count_Z[12]));
    SLE \dsn_1[58]  (.D(dsn_8_Z[58]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[58]));
    SLE \dsn_1[32]  (.D(dsn_8[32]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[32]));
    SLE \dsn_1[45]  (.D(dsn_8[45]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[45]));
    SLE \stage[7]  (.D(stage_ns[7]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        stage_Z[7]));
    SLE \dsn_1[37]  (.D(dsn_8_Z[37]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[37]));
    SLE \dsn_1[33]  (.D(dsn_8[33]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[33]));
    SLE \poll_count[14]  (.D(poll_count_s[14]), .CLK(clk), .EN(
        poll_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(poll_count_Z[14]));
    SLE \dsn_1[68]  (.D(dsn_8_Z[68]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[68]));
    SLE start_d (.D(start), .CLK(clk), .EN(VCC), .ALn(dff_arst), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(start_d_Z));
    CFG3 #( .INIT(8'h20) )  \state_ns_1_0_.m31_e  (.A(apb_read_data[0])
        , .B(un1_poll_countlt22), .C(poll_count_Z[22]), .Y(
        state_ns_1_0__N_63));
    SLE \stage[5]  (.D(stage_ns[5]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        stage_Z[5]));
    SLE \dsn_1[127]  (.D(dsn_8_Z[127]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[127]));
    SLE \dsn_1[117]  (.D(dsn_8_Z[117]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[117]));
    SLE \dsn_1[103]  (.D(dsn_8_Z[103]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[103]));
    SLE \dsn_1[95]  (.D(dsn_8_Z[95]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[95]));
    SLE \poll_count[21]  (.D(poll_count_s[21]), .CLK(clk), .EN(
        poll_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(poll_count_Z[21]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[78]  (.A(apb_read_data[14]), .B(
        dsn[78]), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_Z[78]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[126]  (.A(apb_read_data[30]), .B(
        dsn[126]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[126]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[116]  (.A(apb_read_data[20]), .B(
        dsn[116]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[116]));
    SLE \poll_count[7]  (.D(poll_count_s[7]), .CLK(clk), .EN(
        poll_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(poll_count_Z[7]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[86]  (.A(apb_read_data[22]), .B(
        dsn[86]), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_Z[86]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[59]  (.A(apb_read_data[27]), .B(
        dsn[59]), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_Z[59]));
    SLE \dsn_1[26]  (.D(dsn_8[26]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[26]));
    SLE \dsn_1[72]  (.D(dsn_8[72]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[72]));
    SLE \dsn_1[35]  (.D(dsn_8_Z[35]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[35]));
    SLE \dsn_1[77]  (.D(dsn_8[77]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[77]));
    SLE \service_status_1[5]  (.D(service_status_5_Z[5]), .CLK(clk), 
        .EN(VCC), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(
        GND), .Q(service_status[5]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[31]  (.A(apb_read_data[31]), .B(
        dsn[31]), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_Z[31]));
    SLE \dsn_1[73]  (.D(dsn_8_Z[73]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[73]));
    SLE \dsn_1[46]  (.D(dsn_8[46]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[46]));
    SLE \poll_count[18]  (.D(poll_count_s[18]), .CLK(clk), .EN(
        poll_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(poll_count_Z[18]));
    SLE \dsn_1[88]  (.D(dsn_8_Z[88]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[88]));
    SLE \error_code_1[5]  (.D(error_code_9_Z[5]), .CLK(clk), .EN(VCC), 
        .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        error_code[5]));
    SLE \poll_count[2]  (.D(poll_count_s[2]), .CLK(clk), .EN(
        poll_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(poll_count_Z[2]));
    SLE \dsn_1[96]  (.D(dsn_8[96]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[96]));
    SLE \apb_req_addr[5]  (.D(N_436_i), .CLK(clk), .EN(state_74_d), 
        .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        apb_req_addr_Z[5]));
    ARI1 #( .INIT(20'h48800) )  \poll_count_cry[5]  (.A(VCC), .B(
        poll_count_cry_cy_Y[0]), .C(poll_count_Z[5]), .D(GND), .FCI(
        poll_count_cry_Z[4]), .S(poll_count_s[5]), .Y(
        poll_count_cry_Y[5]), .FCO(poll_count_cry_Z[5]));
    SLE \dsn_1[108]  (.D(dsn_8_Z[108]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[108]));
    ARI1 #( .INIT(20'h48800) )  \poll_count_cry[1]  (.A(VCC), .B(
        poll_count_cry_cy_Y[0]), .C(poll_count_Z[1]), .D(GND), .FCI(
        poll_count_cry_Z[0]), .S(poll_count_s[1]), .Y(
        poll_count_cry_Y[1]), .FCO(poll_count_cry_Z[1]));
    SLE \apb_req_addr[4]  (.D(N_435_i), .CLK(clk), .EN(state_74_d), 
        .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        apb_req_addr_Z[4]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[101]  (.A(apb_read_data[5]), .B(
        dsn[101]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[101]));
    SLE \dsn_1[75]  (.D(dsn_8_Z[75]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[75]));
    CFG2 #( .INIT(4'hD) )  \stage_ns_i_o3[6]  (.A(received_words_Z[0]), 
        .B(received_words_Z[2]), .Y(N_501));
    SLE \dsn_1[9]  (.D(dsn_8[9]), .CLK(clk), .EN(VCC), .ALn(dff_arst), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[9]));
    SLE \dsn_1[36]  (.D(dsn_8_Z[36]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[36]));
    CFG4 #( .INIT(16'h00CA) )  \service_status_5[12]  (.A(
        service_status[12]), .B(apb_read_data[12]), .C(state_10_sqmuxa)
        , .D(N_500_i), .Y(service_status_5_Z[12]));
    SLE \poll_count[5]  (.D(poll_count_s[5]), .CLK(clk), .EN(
        poll_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(poll_count_Z[5]));
    SLE \dsn_1[14]  (.D(dsn_8[14]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[14]));
    SLE \dsn_1[125]  (.D(dsn_8_Z[125]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[125]));
    SLE \dsn_1[115]  (.D(dsn_8_Z[115]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[115]));
    SLE \poll_count[16]  (.D(poll_count_s[16]), .CLK(clk), .EN(
        poll_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(poll_count_Z[16]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[17]  (.A(apb_read_data[17]), .B(
        dsn[17]), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_Z[17]));
    SLE \dsn_1[54]  (.D(dsn_8_Z[54]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[54]));
    SLE \service_status_1[11]  (.D(service_status_5[11]), .CLK(clk), 
        .EN(VCC), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(
        GND), .Q(service_status[11]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[20]  (.A(apb_read_data[20]), .B(
        dsn[20]), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_Z[20]));
    SLE \dsn_1[8]  (.D(dsn_8[8]), .CLK(clk), .EN(VCC), .ALn(dff_arst), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[8]));
    SLE \poll_count[9]  (.D(poll_count_s[9]), .CLK(clk), .EN(
        poll_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(poll_count_Z[9]));
    SLE \dsn_1[76]  (.D(dsn_8_Z[76]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[76]));
    SLE \error_code_1[1]  (.D(error_code_9_Z[1]), .CLK(clk), .EN(VCC), 
        .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        error_code[1]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[92]  (.A(apb_read_data[28]), .B(
        dsn[92]), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_Z[92]));
    SLE \dsn_1[64]  (.D(dsn_8[64]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[64]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[97]  (.A(apb_read_data[1]), .B(
        dsn[97]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[97]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[88]  (.A(apb_read_data[24]), .B(
        dsn[88]), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_Z[88]));
    SLE \dsn_1[28]  (.D(dsn_8_Z[28]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[28]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[93]  (.A(apb_read_data[29]), .B(
        dsn[93]), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_Z[93]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[74]  (.A(apb_read_data[10]), .B(
        dsn[74]), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_Z[74]));
    SLE \dsn_1[48]  (.D(dsn_8_Z[48]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[48]));
    SLE \state[1]  (.D(state_ns[1]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        state_Z[1]));
    ARI1 #( .INIT(20'h48800) )  \poll_count_cry[13]  (.A(VCC), .B(
        poll_count_cry_cy_Y[0]), .C(poll_count_Z[13]), .D(GND), .FCI(
        poll_count_cry_Z[12]), .S(poll_count_s[13]), .Y(
        poll_count_cry_Y[13]), .FCO(poll_count_cry_Z[13]));
    SLE \poll_count[15]  (.D(poll_count_s[15]), .CLK(clk), .EN(
        poll_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(poll_count_Z[15]));
    ARI1 #( .INIT(20'h48800) )  \poll_count_cry[17]  (.A(VCC), .B(
        poll_count_cry_cy_Y[0]), .C(poll_count_Z[17]), .D(GND), .FCI(
        poll_count_cry_Z[16]), .S(poll_count_s[17]), .Y(
        poll_count_cry_Y[17]), .FCO(poll_count_cry_Z[17]));
    CFG2 #( .INIT(4'h8) )  \state_ns_1_0_.m7  (.A(state_ns_1_0__N_7), 
        .B(apb_read_data[1]), .Y(state_ns_1_0__N_8));
    SLE \poll_count[22]  (.D(poll_count_s_Z[22]), .CLK(clk), .EN(
        poll_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(poll_count_Z[22]));
    SLE \service_status_1[6]  (.D(service_status_5[6]), .CLK(clk), .EN(
        VCC), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND)
        , .Q(service_status[6]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[95]  (.A(apb_read_data[31]), .B(
        dsn[95]), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_Z[95]));
    SLE \dsn_1[98]  (.D(dsn_8_Z[98]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[98]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[68]  (.A(apb_read_data[4]), .B(
        dsn[68]), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_Z[68]));
    SLE \dsn_1[84]  (.D(dsn_8_Z[84]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[84]));
    CFG4 #( .INIT(16'h00CA) )  \service_status_5[14]  (.A(
        service_status[14]), .B(apb_read_data[14]), .C(state_10_sqmuxa)
        , .D(N_500_i), .Y(service_status_5_Z[14]));
    SLE \poll_count[6]  (.D(poll_count_s[6]), .CLK(clk), .EN(
        poll_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(poll_count_Z[6]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[16]  (.A(apb_read_data[16]), .B(
        dsn[16]), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_Z[16]));
    SLE \dsn_1[38]  (.D(dsn_8_Z[38]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[38]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[52]  (.A(apb_read_data[20]), .B(
        dsn[52]), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_Z[52]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[123]  (.A(apb_read_data[27]), .B(
        dsn[123]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[123]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[113]  (.A(apb_read_data[17]), .B(
        dsn[113]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[113]));
    ARI1 #( .INIT(20'h40105) )  \poll_count_cry_cy[0]  (.A(stage_Z[4]), 
        .B(N_407), .C(apb_read_data[1]), .D(N_500_i), .FCI(VCC), .S(
        poll_count_cry_cy_S[0]), .Y(poll_count_cry_cy_Y[0]), .FCO(
        poll_count_cry_cy));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[57]  (.A(apb_read_data[25]), .B(
        dsn[57]), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_Z[57]));
    CFG4 #( .INIT(16'h0002) )  busy7 (.A(start), .B(start_d_Z), .C(
        u_master_state[1]), .D(u_master_state[0]), .Y(busy7_Z));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[53]  (.A(apb_read_data[21]), .B(
        dsn[53]), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_Z[53]));
    SLE \error_code_1[6]  (.D(error_code_9_Z[6]), .CLK(clk), .EN(VCC), 
        .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        error_code[6]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[29]  (.A(apb_read_data[29]), .B(
        dsn[29]), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_Z[29]));
    SLE \dsn_1[102]  (.D(dsn_8[102]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[102]));
    SLE \dsn_1[11]  (.D(dsn_8[11]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[11]));
    ARI1 #( .INIT(20'h48800) )  \poll_count_cry[3]  (.A(VCC), .B(
        poll_count_cry_cy_Y[0]), .C(poll_count_Z[3]), .D(GND), .FCI(
        poll_count_cry_Z[2]), .S(poll_count_s[3]), .Y(
        poll_count_cry_Y[3]), .FCO(poll_count_cry_Z[3]));
    SLE \dsn_1[0]  (.D(dsn_8[0]), .CLK(clk), .EN(VCC), .ALn(dff_arst), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[0]));
    SLE \error_code_1[7]  (.D(error_code_9_Z[7]), .CLK(clk), .EN(VCC), 
        .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        error_code[7]));
    SLE \dsn_1[78]  (.D(dsn_8_Z[78]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[78]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[30]  (.A(apb_read_data[30]), .B(
        dsn[30]), .C(N_500_i), .D(dsn_1_sqmuxa_1), .Y(dsn_8_Z[30]));
    CFG2 #( .INIT(4'h8) )  \error_code_9[5]  (.A(un1_state_Z), .B(
        error_code[5]), .Y(error_code_9_Z[5]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[55]  (.A(apb_read_data[23]), .B(
        dsn[55]), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_Z[55]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[105]  (.A(apb_read_data[9]), .B(
        dsn[105]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[105]));
    SLE \dsn_1[51]  (.D(dsn_8_Z[51]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[51]));
    SLE \service_status_1[7]  (.D(service_status_5_Z[7]), .CLK(clk), 
        .EN(VCC), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(
        GND), .Q(service_status[7]));
    CFG4 #( .INIT(16'hAA03) )  \error_code_9[0]  (.A(error_code[0]), 
        .B(error_code_2_sqmuxa_1), .C(N_500_i), .D(un1_state_Z), .Y(
        error_code_9_Z[0]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[120]  (.A(apb_read_data[24]), .B(
        dsn[120]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[120]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[110]  (.A(apb_read_data[14]), .B(
        dsn[110]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[110]));
    SLE pass_Z (.D(pass_1_sqmuxa), .CLK(clk), .EN(
        un1_service_status_0_sqmuxa_8), .ALn(dff_arst), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(pass));
    CFG4 #( .INIT(16'h00CA) )  \service_status_5[4]  (.A(
        service_status[4]), .B(apb_read_data[4]), .C(state_10_sqmuxa), 
        .D(N_500_i), .Y(service_status_5_Z[4]));
    SLE \dsn_1[61]  (.D(dsn_8_Z[61]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[61]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[84]  (.A(apb_read_data[20]), .B(
        dsn[84]), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_Z[84]));
    SLE \dsn_1[24]  (.D(dsn_8_Z[24]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[24]));
    ARI1 #( .INIT(20'h48800) )  \poll_count_cry[16]  (.A(VCC), .B(
        poll_count_cry_cy_Y[0]), .C(poll_count_Z[16]), .D(GND), .FCI(
        poll_count_cry_Z[15]), .S(poll_count_s[16]), .Y(
        poll_count_cry_Y[16]), .FCO(poll_count_cry_Z[16]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[49]  (.A(apb_read_data[17]), .B(
        dsn[49]), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_Z[49]));
    CFG4 #( .INIT(16'hFFDF) )  un1_state (.A(N_396_i), .B(
        error_code_0_sqmuxa_1_Z), .C(N_204_i), .D(state_74_d), .Y(
        un1_state_Z));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[71]  (.A(apb_read_data[7]), .B(
        dsn[71]), .C(N_500_i), .D(dsn_1_sqmuxa_5), .Y(dsn_8_Z[71]));
    SLE \dsn_1[44]  (.D(dsn_8[44]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[44]));
    SLE \dsn_1[123]  (.D(dsn_8_Z[123]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[123]));
    SLE \dsn_1[113]  (.D(dsn_8_Z[113]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[113]));
    CFG4 #( .INIT(16'hAACF) )  \error_code_9[2]  (.A(error_code[2]), 
        .B(error_code_2_sqmuxa_1), .C(error_code_cnst_i_a2_0_Z[2]), .D(
        un1_state_Z), .Y(error_code_9_Z[2]));
    CFG3 #( .INIT(8'hAC) )  \error_code_9[1]  (.A(error_code[1]), .B(
        error_code_4_sqmuxa), .C(un1_state_Z), .Y(error_code_9_Z[1]));
    CFG2 #( .INIT(4'h8) )  \error_code_9[7]  (.A(un1_state_Z), .B(
        error_code[7]), .Y(error_code_9_Z[7]));
    SLE \poll_count[8]  (.D(poll_count_s[8]), .CLK(clk), .EN(
        poll_counte), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(poll_count_Z[8]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[56]  (.A(apb_read_data[24]), .B(
        dsn[56]), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_Z[56]));
    SLE \dsn_1[94]  (.D(dsn_8_Z[94]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[94]));
    SLE \dsn_1[81]  (.D(dsn_8_Z[81]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[81]));
    SLE \service_status_1[8]  (.D(service_status_5[8]), .CLK(clk), .EN(
        VCC), .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND)
        , .Q(service_status[8]));
    CFG4 #( .INIT(16'h5404) )  \state_ns_1_0_.m32  (.A(
        apb_read_data[2]), .B(state_Z[1]), .C(state_ns_1_0__N_63), .D(
        state_ns_1_0__N_8), .Y(state_ns_1_0__N_33));
    SLE \dsn_1[34]  (.D(dsn_8[34]), .CLK(clk), .EN(VCC), .ALn(dff_arst)
        , .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(dsn[34]));
    SLE done_Z (.D(un1_done_0_sqmuxa), .CLK(clk), .EN(
        un1_service_status_0_sqmuxa_10), .ALn(dff_arst), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(done));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[108]  (.A(apb_read_data[12]), .B(
        dsn[108]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[108]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[39]  (.A(apb_read_data[7]), .B(
        dsn[39]), .C(N_500_i), .D(dsn_1_sqmuxa_3), .Y(dsn_8_Z[39]));
    SLE \dsn_1[118]  (.D(dsn_8_Z[118]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[118]));
    SLE \dsn_1[100]  (.D(dsn_8_Z[100]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[100]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[98]  (.A(apb_read_data[2]), .B(
        dsn[98]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[98]));
    SLE \dsn_1[104]  (.D(dsn_8[104]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        dsn[104]));
    SLE \stage[3]  (.D(stage_ns[3]), .CLK(clk), .EN(VCC), .ALn(
        dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        stage_Z[3]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[121]  (.A(apb_read_data[25]), .B(
        dsn[121]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[121]));
    CFG4 #( .INIT(16'h0A0C) )  \dsn_8[111]  (.A(apb_read_data[15]), .B(
        dsn[111]), .C(N_500_i), .D(dsn_1_sqmuxa_7), .Y(dsn_8_Z[111]));
    ARI1 #( .INIT(20'h48800) )  \poll_count_s[22]  (.A(VCC), .B(
        poll_count_cry_cy_Y[0]), .C(poll_count_Z[22]), .D(GND), .FCI(
        poll_count_cry_Z[21]), .S(poll_count_s_Z[22]), .Y(
        poll_count_s_Y[22]), .FCO(poll_count_s_FCO[22]));
    SLE \error_code_1[3]  (.D(error_code_9_Z[3]), .CLK(clk), .EN(VCC), 
        .ALn(dff_arst), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        error_code[3]));
    
endmodule


module CORERESET_PF_C0_CORERESET_PF_C0_0_CORERESET_PF(
       PF_INIT_MONITOR_C0_0_FABRIC_POR_N,
       PF_INIT_MONITOR_C0_0_DEVICE_INIT_DONE,
       dff,
       PF_CLK_DIV_C0_0_CLK_OUT
    );
input  PF_INIT_MONITOR_C0_0_FABRIC_POR_N;
input  PF_INIT_MONITOR_C0_0_DEVICE_INIT_DONE;
output dff;
input  PF_CLK_DIV_C0_0_CLK_OUT;

    wire [0:0] dff_12_Z;
    wire [0:0] dff_11_Z;
    wire [0:0] dff_10_Z;
    wire [0:0] dff_9_Z;
    wire [0:0] dff_8_Z;
    wire [0:0] dff_7_Z;
    wire [0:0] dff_6_Z;
    wire [0:0] dff_5_Z;
    wire [0:0] dff_4_Z;
    wire [0:0] dff_3_Z;
    wire [0:0] dff_2_Z;
    wire [0:0] dff_1_Z;
    wire [0:0] dff_0_Z;
    wire [0:0] dff_14_Z;
    wire [0:0] dff_13_Z;
    wire VCC, un1_INTERNAL_RST_i, GND;
    
    GND GND_Z (.Y(GND));
    SLE \dff_8[0]  (.D(dff_7_Z[0]), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(
        VCC), .ALn(un1_INTERNAL_RST_i), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(dff_8_Z[0]));
    SLE \dff_11[0]  (.D(dff_10_Z[0]), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), 
        .EN(VCC), .ALn(un1_INTERNAL_RST_i), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(dff_11_Z[0]));
    SLE \dff_12[0]  (.D(dff_11_Z[0]), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), 
        .EN(VCC), .ALn(un1_INTERNAL_RST_i), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(dff_12_Z[0]));
    VCC VCC_Z (.Y(VCC));
    SLE \dff_4[0]  (.D(dff_3_Z[0]), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(
        VCC), .ALn(un1_INTERNAL_RST_i), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(dff_4_Z[0]));
    SLE \dff_1[0]  (.D(dff_0_Z[0]), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(
        VCC), .ALn(un1_INTERNAL_RST_i), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(dff_1_Z[0]));
    SLE \dff_9[0]  (.D(dff_8_Z[0]), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(
        VCC), .ALn(un1_INTERNAL_RST_i), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(dff_9_Z[0]));
    SLE \dff_15[0]  (.D(dff_14_Z[0]), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), 
        .EN(VCC), .ALn(un1_INTERNAL_RST_i), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(dff));
    SLE \dff_7[0]  (.D(dff_6_Z[0]), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(
        VCC), .ALn(un1_INTERNAL_RST_i), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(dff_7_Z[0]));
    SLE \dff_3[0]  (.D(dff_2_Z[0]), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(
        VCC), .ALn(un1_INTERNAL_RST_i), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(dff_3_Z[0]));
    SLE \dff_13[0]  (.D(dff_12_Z[0]), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), 
        .EN(VCC), .ALn(un1_INTERNAL_RST_i), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(dff_13_Z[0]));
    CFG2 #( .INIT(4'h8) )  un1_D (.A(
        PF_INIT_MONITOR_C0_0_DEVICE_INIT_DONE), .B(
        PF_INIT_MONITOR_C0_0_FABRIC_POR_N), .Y(un1_INTERNAL_RST_i));
    SLE \dff_10[0]  (.D(dff_9_Z[0]), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), 
        .EN(VCC), .ALn(un1_INTERNAL_RST_i), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(dff_10_Z[0]));
    SLE \dff_6[0]  (.D(dff_5_Z[0]), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(
        VCC), .ALn(un1_INTERNAL_RST_i), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(dff_6_Z[0]));
    SLE \dff_5[0]  (.D(dff_4_Z[0]), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(
        VCC), .ALn(un1_INTERNAL_RST_i), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(dff_5_Z[0]));
    SLE \dff_2[0]  (.D(dff_1_Z[0]), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(
        VCC), .ALn(un1_INTERNAL_RST_i), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(dff_2_Z[0]));
    SLE \dff_0[0]  (.D(VCC), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), 
        .ALn(un1_INTERNAL_RST_i), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(
        GND), .Q(dff_0_Z[0]));
    SLE \dff_14[0]  (.D(dff_13_Z[0]), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), 
        .EN(VCC), .ALn(un1_INTERNAL_RST_i), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(dff_14_Z[0]));
    
endmodule


module CORERESET_PF_C0(
       PF_CLK_DIV_C0_0_CLK_OUT,
       dff,
       PF_INIT_MONITOR_C0_0_DEVICE_INIT_DONE,
       PF_INIT_MONITOR_C0_0_FABRIC_POR_N
    );
input  PF_CLK_DIV_C0_0_CLK_OUT;
output dff;
input  PF_INIT_MONITOR_C0_0_DEVICE_INIT_DONE;
input  PF_INIT_MONITOR_C0_0_FABRIC_POR_N;

    wire GND, VCC;
    
    VCC VCC_Z (.Y(VCC));
    CORERESET_PF_C0_CORERESET_PF_C0_0_CORERESET_PF CORERESET_PF_C0_0 (
        .PF_INIT_MONITOR_C0_0_FABRIC_POR_N(
        PF_INIT_MONITOR_C0_0_FABRIC_POR_N), 
        .PF_INIT_MONITOR_C0_0_DEVICE_INIT_DONE(
        PF_INIT_MONITOR_C0_0_DEVICE_INIT_DONE), .dff(dff), 
        .PF_CLK_DIV_C0_0_CLK_OUT(PF_CLK_DIV_C0_0_CLK_OUT));
    GND GND_Z (.Y(GND));
    
endmodule


module start_sync(
       start_c,
       PF_CLK_DIV_C0_0_CLK_OUT,
       dff,
       start_sync_0_start_out
    );
input  start_c;
input  PF_CLK_DIV_C0_0_CLK_OUT;
input  dff;
output start_sync_0_start_out;

    wire VCC, start_meta_Z, GND;
    
    SLE start_meta (.D(start_c), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(
        VCC), .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        start_meta_Z));
    VCC VCC_Z (.Y(VCC));
    SLE start_out (.D(start_meta_Z), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), 
        .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), 
        .Q(start_sync_0_start_out));
    GND GND_Z (.Y(GND));
    
endmodule


module CoreSysServices_PF_APBS_Z4(
       main_curr_state,
       dsn_reader_0_APBMaster_PADDR,
       ac_reg_req_0,
       ac_reg_wcnt_2,
       ac_reg_wcnt_0,
       ac_reg_rcnt_2,
       ac_reg_rcnt_0,
       reg_rdata_12,
       reg_rdata_r,
       ca_reg_status,
       STATUS_net_0_5,
       STATUS_net_0_4,
       STATUS_net_0_3,
       STATUS_net_0_2,
       STATUS_net_0_1,
       STATUS_net_0_0,
       STATUS_net_0_15,
       STATUS_net_0_14,
       STATUS_net_0_13,
       STATUS_net_0_12,
       STATUS_net_0_11,
       STATUS_net_0_10,
       ca_reg_mbxrdata,
       ca_reg_mbxecc,
       ac_reg_mbxwdata_0,
       ac_reg_mbxwdata_2,
       ac_calc_mbxwraddr_0,
       ac_calc_mbxwraddr_2,
       dsn_reader_0_APBMaster_PWDATA_0,
       dsn_reader_0_APBMaster_PWDATA_2,
       ac_calc_mbxrdaddr_0,
       ac_calc_mbxrdaddr_2,
       ac_reg_cmd_2,
       ac_reg_cmd_0,
       ac_status_rddone_1z,
       ca_main_reg_wen,
       hold_pready23,
       PREADY_1_1z,
       BKIF_HOLD_READY,
       do_mbxwr,
       hold_pready21,
       dsn_reader_0_APBMaster_PWRITE,
       dsn_reader_0_APBMaster_PSELx,
       dsn_reader_0_APBMaster_PENABLE,
       sync_out_ack,
       ssi_next_state26,
       ca_clrmbxwdata_upd,
       ac_sysserv_busy_1z,
       ca_ff_inprog,
       ca_sysserv_inprog,
       ca_ss_busy_fallpulse_1z,
       apb_rden_1z,
       ca_status_wen,
       ac_mbxrdata_upd_1z,
       ac_mbxwdata_upd_1z,
       ca_mbx_ren,
       ca_clrmbxrdata_upd,
       ca_reg_busy,
       ca_ss_busy,
       PF_CLK_DIV_C0_0_CLK_OUT,
       dff
    );
input  [2:1] main_curr_state;
input  [5:2] dsn_reader_0_APBMaster_PADDR;
output ac_reg_req_0;
output ac_reg_wcnt_2;
output ac_reg_wcnt_0;
output ac_reg_rcnt_2;
output ac_reg_rcnt_0;
output [31:0] reg_rdata_12;
output [31:0] reg_rdata_r;
input  [9:6] ca_reg_status;
input  STATUS_net_0_5;
input  STATUS_net_0_4;
input  STATUS_net_0_3;
input  STATUS_net_0_2;
input  STATUS_net_0_1;
input  STATUS_net_0_0;
input  STATUS_net_0_15;
input  STATUS_net_0_14;
input  STATUS_net_0_13;
input  STATUS_net_0_12;
input  STATUS_net_0_11;
input  STATUS_net_0_10;
input  [31:0] ca_reg_mbxrdata;
input  [1:0] ca_reg_mbxecc;
output ac_reg_mbxwdata_0;
output ac_reg_mbxwdata_2;
output ac_calc_mbxwraddr_0;
output ac_calc_mbxwraddr_2;
input  dsn_reader_0_APBMaster_PWDATA_0;
input  dsn_reader_0_APBMaster_PWDATA_2;
output ac_calc_mbxrdaddr_0;
output ac_calc_mbxrdaddr_2;
output ac_reg_cmd_2;
output ac_reg_cmd_0;
output ac_status_rddone_1z;
input  ca_main_reg_wen;
input  hold_pready23;
output PREADY_1_1z;
input  BKIF_HOLD_READY;
input  do_mbxwr;
input  hold_pready21;
input  dsn_reader_0_APBMaster_PWRITE;
input  dsn_reader_0_APBMaster_PSELx;
input  dsn_reader_0_APBMaster_PENABLE;
input  sync_out_ack;
input  ssi_next_state26;
input  ca_clrmbxwdata_upd;
output ac_sysserv_busy_1z;
input  ca_ff_inprog;
input  ca_sysserv_inprog;
output ca_ss_busy_fallpulse_1z;
output apb_rden_1z;
input  ca_status_wen;
output ac_mbxrdata_upd_1z;
output ac_mbxwdata_upd_1z;
input  ca_mbx_ren;
input  ca_clrmbxrdata_upd;
input  ca_reg_busy;
input  ca_ss_busy;
input  PF_CLK_DIV_C0_0_CLK_OUT;
input  dff;

    wire [0:0] ca_mbx_ren_r3_Z;
    wire [0:0] ca_mbx_ren_r2_Z;
    wire [0:0] ca_mbx_ren_r1_Z;
    wire [2:0] reg_sysservcmd_Z;
    wire [2:0] reg_mbxradrdesc_Z;
    wire [2:0] reg_mbxwadrdesc_Z;
    wire [2:0] reg_mbxrcnt_Z;
    wire [2:0] reg_mbxwcnt_Z;
    wire [31:0] reg_mbxrdata_Z;
    wire [15:0] reg_sysservstat_Z;
    wire [1:0] reg_mbxeccstat_Z;
    wire [1:0] reg_sysservuser_Z;
    wire [1:1] reg_sysservuser_6_iv_i_Z;
    wire [5:0] reg_sysservreq_Z;
    wire [3:0] reg_sysservreq_7_Z;
    wire [1:1] ac_reg_req_Z;
    wire [2:1] reg_sysservreq_7_1_Z;
    wire [3:3] reg_sysservreq_7_1;
    wire [0:0] reg_sysservreq_7_2_Z;
    wire [0:0] reg_mbxeccstat_m;
    wire [0:0] reg_rdata_12_iv_4_Z;
    wire [0:0] reg_rdata_12_iv_3_Z;
    wire [0:0] reg_rdata_12_iv_2_Z;
    wire [0:0] reg_rdata_12_iv_1_Z;
    wire [2:2] reg_rdata_12_0_iv_3_Z;
    wire [2:2] reg_rdata_12_0_iv_2_Z;
    wire [2:1] reg_rdata_12_0_iv_1_Z;
    wire [5:1] reg_rdata_12_0_iv_0_Z;
    wire [0:0] reg_rdata_12_iv_5_Z;
    wire apb_rdvld8_Z, apb_rdvld8_i_0, ca_reg_busy_fallpulse_r_Z, VCC, 
        ca_reg_busy_fallpulse_Z, GND, ca_ss_busy_r_Z, ca_reg_busy_r_Z, 
        ca_clrmbxrdata_upd_r_Z, ca_mbx_ren_r4, apb_rdvld_Z, 
        un2_ca_clrmbxrdata_upd_pedge_Z, apb_serv_busy_Z, 
        apb_serv_busy7_i_Z, un1_apb_serv_busy7_1_Z, 
        ac_mbxwdata_upd8_i_Z, un1_reg_mbxwdata5_Z, 
        ac_calc_mbxrdaddr5_Z, ac_calc_mbxwraddr5_Z, reg_mbxradrdesc9_Z, 
        reg_mbxwadrdesc9_Z, reg_mbxwdata5_Z, reg_sysservcmd8_Z, 
        reg_mbxrcnt9_Z, reg_mbxwcnt7_Z, ca_clrmbxrdata_upd_pedge_Z, 
        un2_ca_clrmbxrdata_upd_pedge_i, reg_sysservreq_7_9_1_Z, 
        ca_reg_busy_fallpulse_r_RNIKP44B_Z, reg_sysservreq_7_5_1_Z, 
        reg_rdata21_Z, reg_sysservreq30_Z, un1_apb_wren_i, 
        reg_rdata21_1, un4_ac_status_rddone_Z, reg_rdata20_Z, 
        reg_rdata18_Z, reg_rdata22_Z, reg_rdata14_Z, reg_rdata19_Z, 
        reg_rdata23_Z, reg_rdata17_Z, reg_rdata16_Z, 
        reg_sysservreq30_0, PREADY_1_1_Z, PREADY_1_2_Z, apb_wren_Z, 
        N_444, N_443, N_371, N_370, N_139, N_138, N_137, N_136, N_135, 
        N_134, N_133, N_132, N_131, N_42;
    
    CFG4 #( .INIT(16'hECA0) )  \reg_rdata_12_0_iv[15]  (.A(
        reg_sysservstat_Z[15]), .B(reg_mbxrdata_Z[15]), .C(
        un4_ac_status_rddone_Z), .D(reg_rdata20_Z), .Y(
        reg_rdata_12[15]));
    CFG4 #( .INIT(16'h0008) )  reg_rdata23 (.A(
        dsn_reader_0_APBMaster_PADDR[5]), .B(
        dsn_reader_0_APBMaster_PADDR[4]), .C(
        dsn_reader_0_APBMaster_PADDR[3]), .D(
        dsn_reader_0_APBMaster_PADDR[2]), .Y(reg_rdata23_Z));
    CFG4 #( .INIT(16'h0203) )  \reg_sysservreq_7_1[1]  (.A(
        ca_reg_busy_fallpulse_r_Z), .B(ca_ss_busy_fallpulse_1z), .C(
        reg_sysservreq30_Z), .D(un1_apb_wren_i), .Y(
        reg_sysservreq_7_1_Z[1]));
    CFG2 #( .INIT(4'h8) )  reg_sysservcmd8 (.A(apb_wren_Z), .B(
        reg_rdata14_Z), .Y(reg_sysservcmd8_Z));
    SLE \reg_rdata_r_Z[15]  (.D(reg_rdata_12[15]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[15]));
    CFG2 #( .INIT(4'h8) )  ac_sysserv_busy (.A(ca_reg_busy), .B(
        reg_sysservreq_Z[1]), .Y(ac_sysserv_busy_1z));
    SLE \ac_reg_wcnt[2]  (.D(reg_mbxwcnt_Z[2]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(ac_reg_wcnt_2));
    CFG4 #( .INIT(16'hFFEC) )  PREADY_1 (.A(do_mbxwr), .B(PREADY_1_2_Z)
        , .C(hold_pready21), .D(BKIF_HOLD_READY), .Y(PREADY_1_1z));
    CFG4 #( .INIT(16'h0203) )  \reg_sysservreq_7_1[2]  (.A(
        ca_reg_busy_fallpulse_r_Z), .B(ca_ss_busy_fallpulse_1z), .C(
        reg_sysservreq30_Z), .D(un1_apb_wren_i), .Y(
        reg_sysservreq_7_1_Z[2]));
    SLE ca_reg_busy_fallpulse_r (.D(ca_reg_busy_fallpulse_Z), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(ca_reg_busy_fallpulse_r_Z));
    CFG2 #( .INIT(4'h8) )  \reg_mbxrdata_RNIN9CV6[22]  (.A(
        reg_rdata20_Z), .B(reg_mbxrdata_Z[22]), .Y(reg_rdata_12[22]));
    CFG4 #( .INIT(16'hECA0) )  \reg_rdata_12_0_iv[14]  (.A(
        reg_sysservstat_Z[14]), .B(reg_mbxrdata_Z[14]), .C(
        un4_ac_status_rddone_Z), .D(reg_rdata20_Z), .Y(
        reg_rdata_12[14]));
    SLE \reg_mbxrdata[5]  (.D(ca_reg_mbxrdata[5]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[5]));
    CFG2 #( .INIT(4'h2) )  ca_clrmbxrdata_upd_pedge (.A(
        ca_clrmbxrdata_upd), .B(ca_clrmbxrdata_upd_r_Z), .Y(
        ca_clrmbxrdata_upd_pedge_Z));
    SLE \reg_mbxrdata[24]  (.D(ca_reg_mbxrdata[24]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[24]));
    CFG3 #( .INIT(8'h08) )  un1_apb_wren (.A(apb_wren_Z), .B(
        reg_rdata16_Z), .C(ca_reg_busy), .Y(un1_apb_wren_i));
    CFG4 #( .INIT(16'hEAC0) )  \reg_rdata_12_0_iv_0[5]  (.A(
        reg_rdata16_Z), .B(un4_ac_status_rddone_Z), .C(
        reg_sysservstat_Z[5]), .D(reg_sysservreq_Z[5]), .Y(
        reg_rdata_12_0_iv_0_Z[5]));
    CFG1 #( .INIT(2'h1) )  apb_rdvld_RNO (.A(apb_rdvld8_Z), .Y(
        apb_rdvld8_i_0));
    SLE \reg_mbxrdata[28]  (.D(ca_reg_mbxrdata[28]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[28]));
    CFG4 #( .INIT(16'h8000) )  ac_calc_mbxwraddr5 (.A(
        dsn_reader_0_APBMaster_PENABLE), .B(
        dsn_reader_0_APBMaster_PSELx), .C(
        dsn_reader_0_APBMaster_PWRITE), .D(reg_rdata22_Z), .Y(
        ac_calc_mbxwraddr5_Z));
    SLE \reg_mbxrdata[26]  (.D(ca_reg_mbxrdata[26]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[26]));
    CFG4 #( .INIT(16'hECA0) )  \reg_rdata_12_0_iv[6]  (.A(
        reg_sysservstat_Z[6]), .B(reg_mbxrdata_Z[6]), .C(
        un4_ac_status_rddone_Z), .D(reg_rdata20_Z), .Y(reg_rdata_12[6])
        );
    SLE \reg_mbxrdata[29]  (.D(ca_reg_mbxrdata[29]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[29]));
    SLE \reg_sysservstat[2]  (.D(STATUS_net_0_2), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_status_wen), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_sysservstat_Z[2]));
    SLE \reg_mbxrdata[15]  (.D(ca_reg_mbxrdata[15]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[15]));
    CFG4 #( .INIT(16'hBA30) )  \reg_sysservreq_7[2]  (.A(
        reg_sysservreq_7_9_1_Z), .B(reg_sysservreq_7_1_Z[2]), .C(
        reg_sysservreq_Z[2]), .D(ca_reg_busy_fallpulse_r_RNIKP44B_Z), 
        .Y(reg_sysservreq_7_Z[2]));
    CFG4 #( .INIT(16'hFFEC) )  \reg_rdata_12_0_iv[1]  (.A(
        reg_mbxrdata_Z[1]), .B(reg_rdata_12_0_iv_0_Z[1]), .C(
        reg_rdata20_Z), .D(reg_rdata_12_0_iv_1_Z[1]), .Y(
        reg_rdata_12[1]));
    CFG4 #( .INIT(16'hECA0) )  \reg_rdata_12_0_iv[9]  (.A(
        reg_sysservstat_Z[9]), .B(reg_mbxrdata_Z[9]), .C(
        un4_ac_status_rddone_Z), .D(reg_rdata20_Z), .Y(reg_rdata_12[9])
        );
    CFG2 #( .INIT(4'h8) )  \reg_mbxrdata_RNIPBCV6[24]  (.A(
        reg_rdata20_Z), .B(reg_mbxrdata_Z[24]), .Y(reg_rdata_12[24]));
    SLE \reg_mbxrdata[11]  (.D(ca_reg_mbxrdata[11]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[11]));
    CFG4 #( .INIT(16'h0040) )  apb_rden (.A(
        dsn_reader_0_APBMaster_PWRITE), .B(
        dsn_reader_0_APBMaster_PENABLE), .C(
        dsn_reader_0_APBMaster_PSELx), .D(PREADY_1_1z), .Y(apb_rden_1z)
        );
    CFG2 #( .INIT(4'hE) )  un2_ca_clrmbxrdata_upd_pedge (.A(
        apb_rdvld8_Z), .B(ca_clrmbxrdata_upd_pedge_Z), .Y(
        un2_ca_clrmbxrdata_upd_pedge_Z));
    CFG4 #( .INIT(16'h0040) )  reg_rdata19 (.A(
        dsn_reader_0_APBMaster_PADDR[5]), .B(
        dsn_reader_0_APBMaster_PADDR[4]), .C(
        dsn_reader_0_APBMaster_PADDR[3]), .D(
        dsn_reader_0_APBMaster_PADDR[2]), .Y(reg_rdata19_Z));
    CFG2 #( .INIT(4'h8) )  \reg_mbxrdata_RNIM8CV6[21]  (.A(
        reg_rdata20_Z), .B(reg_mbxrdata_Z[21]), .Y(reg_rdata_12[21]));
    SLE \reg_mbxrdata[10]  (.D(ca_reg_mbxrdata[10]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[10]));
    CFG2 #( .INIT(4'h4) )  reg_sysservreq_7_9_1 (.A(un1_apb_wren_i), 
        .B(ca_ff_inprog), .Y(reg_sysservreq_7_9_1_Z));
    CFG4 #( .INIT(16'hFFFE) )  \reg_rdata_12_0_iv[2]  (.A(
        reg_rdata_12_0_iv_0_Z[2]), .B(reg_rdata_12_0_iv_2_Z[2]), .C(
        reg_rdata_12_0_iv_3_Z[2]), .D(reg_rdata_12_0_iv_1_Z[2]), .Y(
        reg_rdata_12[2]));
    SLE \reg_rdata_r_Z[29]  (.D(reg_rdata_12[29]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[29]));
    SLE \ac_reg_req[1]  (.D(reg_sysservreq_Z[1]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(ac_reg_req_Z[1]));
    CFG3 #( .INIT(8'hF8) )  \reg_rdata_12_0_iv[4]  (.A(
        reg_mbxrdata_Z[4]), .B(reg_rdata20_Z), .C(
        reg_rdata_12_0_iv_0_Z[4]), .Y(reg_rdata_12[4]));
    CFG4 #( .INIT(16'hECA0) )  \reg_rdata_12_iv_4[0]  (.A(
        reg_sysservstat_Z[0]), .B(reg_mbxrdata_Z[0]), .C(
        un4_ac_status_rddone_Z), .D(reg_rdata20_Z), .Y(
        reg_rdata_12_iv_4_Z[0]));
    SLE \reg_sysservreq[4]  (.D(reg_sysservreq_7_5_1_Z), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(
        ca_reg_busy_fallpulse_r_RNIKP44B_Z), .ALn(dff), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_sysservreq_Z[4]));
    SLE \ac_reg_rcnt[0]  (.D(reg_mbxrcnt_Z[0]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(ac_reg_rcnt_0));
    SLE \reg_sysservstat[1]  (.D(STATUS_net_0_1), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_status_wen), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_sysservstat_Z[1]));
    SLE \reg_rdata_r_Z[16]  (.D(reg_rdata_12[16]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[16]));
    SLE \reg_mbxrdata[23]  (.D(ca_reg_mbxrdata[23]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[23]));
    CFG3 #( .INIT(8'hF8) )  un1_reg_mbxwdata5 (.A(ac_mbxwdata_upd_1z), 
        .B(ca_clrmbxwdata_upd), .C(reg_mbxwdata5_Z), .Y(
        un1_reg_mbxwdata5_Z));
    CFG2 #( .INIT(4'h8) )  \reg_mbxrdata_RNITEBV6[19]  (.A(
        reg_rdata20_Z), .B(reg_mbxrdata_Z[19]), .Y(reg_rdata_12[19]));
    CFG2 #( .INIT(4'h8) )  apb_rdvld8 (.A(apb_rden_1z), .B(
        reg_rdata20_Z), .Y(apb_rdvld8_Z));
    SLE \reg_rdata_r_Z[12]  (.D(reg_rdata_12[12]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[12]));
    CFG4 #( .INIT(16'hECA0) )  \reg_rdata_12_0_iv[13]  (.A(
        reg_sysservstat_Z[13]), .B(reg_mbxrdata_Z[13]), .C(
        un4_ac_status_rddone_Z), .D(reg_rdata20_Z), .Y(
        reg_rdata_12[13]));
    CFG2 #( .INIT(4'h8) )  reg_mbxwcnt7 (.A(apb_wren_Z), .B(
        reg_rdata18_Z), .Y(reg_mbxwcnt7_Z));
    SLE \reg_sysservstat[7]  (.D(ca_reg_status[7]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_status_wen), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_sysservstat_Z[7]));
    SLE \reg_mbxrdata[4]  (.D(ca_reg_mbxrdata[4]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[4]));
    SLE \reg_rdata_r_Z[27]  (.D(reg_rdata_12[27]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[27]));
    CFG2 #( .INIT(4'h8) )  reg_mbxradrdesc9 (.A(apb_wren_Z), .B(
        reg_rdata21_Z), .Y(reg_mbxradrdesc9_Z));
    CFG4 #( .INIT(16'hECA0) )  \reg_rdata_12_0_iv_3[2]  (.A(
        reg_sysservstat_Z[2]), .B(reg_mbxrdata_Z[2]), .C(
        un4_ac_status_rddone_Z), .D(reg_rdata20_Z), .Y(
        reg_rdata_12_0_iv_3_Z[2]));
    SLE \reg_mbxrdata[14]  (.D(ca_reg_mbxrdata[14]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[14]));
    CFG4 #( .INIT(16'hECA0) )  \reg_rdata_12_0_iv[12]  (.A(
        reg_sysservstat_Z[12]), .B(reg_mbxrdata_Z[12]), .C(
        un4_ac_status_rddone_Z), .D(reg_rdata20_Z), .Y(
        reg_rdata_12[12]));
    SLE \reg_rdata_r_Z[3]  (.D(reg_rdata_12[3]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[3]));
    SLE \reg_mbxrdata[18]  (.D(ca_reg_mbxrdata[18]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[18]));
    SLE \reg_mbxrdata[16]  (.D(ca_reg_mbxrdata[16]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[16]));
    SLE \reg_mbxrdata[19]  (.D(ca_reg_mbxrdata[19]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[19]));
    SLE \reg_rdata_r_Z[28]  (.D(reg_rdata_12[28]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[28]));
    CFG2 #( .INIT(4'h8) )  \reg_mbxrdata_RNISECV6[27]  (.A(
        reg_rdata20_Z), .B(reg_mbxrdata_Z[27]), .Y(reg_rdata_12[27]));
    SLE \reg_rdata_r_Z[24]  (.D(reg_rdata_12[24]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[24]));
    SLE ca_ss_busy_r (.D(ca_ss_busy), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), 
        .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), 
        .Q(ca_ss_busy_r_Z));
    SLE \reg_sysservstat[12]  (.D(STATUS_net_0_12), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_status_wen), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_sysservstat_Z[12])
        );
    SLE \reg_mbxrdata[31]  (.D(ca_reg_mbxrdata[31]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[31]));
    SLE \reg_rdata_r_Z[11]  (.D(reg_rdata_12[11]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[11]));
    CFG4 #( .INIT(16'hECA0) )  \reg_rdata_12_0_iv[8]  (.A(
        reg_sysservstat_Z[8]), .B(reg_mbxrdata_Z[8]), .C(
        un4_ac_status_rddone_Z), .D(reg_rdata20_Z), .Y(reg_rdata_12[8])
        );
    CFG4 #( .INIT(16'h0100) )  reg_rdata14 (.A(
        dsn_reader_0_APBMaster_PADDR[5]), .B(
        dsn_reader_0_APBMaster_PADDR[4]), .C(
        dsn_reader_0_APBMaster_PADDR[3]), .D(
        dsn_reader_0_APBMaster_PADDR[2]), .Y(reg_rdata14_Z));
    SLE \reg_rdata_r_Z[4]  (.D(reg_rdata_12[4]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[4]));
    SLE \reg_mbxrdata[30]  (.D(ca_reg_mbxrdata[30]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[30]));
    CFG2 #( .INIT(4'h8) )  \reg_mbxrdata_RNITFCV6[28]  (.A(
        reg_rdata20_Z), .B(reg_mbxrdata_Z[28]), .Y(reg_rdata_12[28]));
    SLE \reg_mbxrdata[9]  (.D(ca_reg_mbxrdata[9]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[9]));
    SLE \reg_rdata_r_Z[25]  (.D(reg_rdata_12[25]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[25]));
    SLE \reg_sysservstat[10]  (.D(STATUS_net_0_10), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_status_wen), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_sysservstat_Z[10])
        );
    SLE \reg_mbxwdata[2]  (.D(dsn_reader_0_APBMaster_PWDATA_2), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(reg_mbxwdata5_Z), .ALn(dff), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ac_reg_mbxwdata_2));
    SLE \ac_reg_cmd[2]  (.D(reg_sysservcmd_Z[2]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(ac_reg_cmd_2));
    CFG2 #( .INIT(4'h8) )  \reg_mbxrdata_RNIOACV6[23]  (.A(
        reg_rdata20_Z), .B(reg_mbxrdata_Z[23]), .Y(reg_rdata_12[23]));
    SLE \reg_sysservstat[8]  (.D(ca_reg_status[8]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_status_wen), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_sysservstat_Z[8]));
    CFG4 #( .INIT(16'hFFFE) )  \reg_rdata_12_iv[0]  (.A(
        reg_rdata_12_iv_3_Z[0]), .B(reg_rdata_12_iv_2_Z[0]), .C(
        reg_rdata_12_iv_4_Z[0]), .D(reg_rdata_12_iv_5_Z[0]), .Y(
        reg_rdata_12[0]));
    SLE \reg_rdata_r_Z[13]  (.D(reg_rdata_12[13]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[13]));
    SLE \ac_reg_req[0]  (.D(reg_sysservreq_Z[0]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(ac_reg_req_0));
    SLE \ac_calc_mbxrdaddr[0]  (.D(dsn_reader_0_APBMaster_PWDATA_0), 
        .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(ac_calc_mbxrdaddr5_Z), .ALn(
        dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ac_calc_mbxrdaddr_0));
    SLE \reg_sysservstat[0]  (.D(STATUS_net_0_0), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_status_wen), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_sysservstat_Z[0]));
    CFG4 #( .INIT(16'hECA0) )  \reg_rdata_12_iv_3[0]  (.A(
        reg_sysservcmd_Z[0]), .B(reg_sysservreq_Z[0]), .C(
        reg_rdata14_Z), .D(reg_rdata16_Z), .Y(reg_rdata_12_iv_3_Z[0]));
    SLE \reg_mbxrdata[7]  (.D(ca_reg_mbxrdata[7]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[7]));
    CFG4 #( .INIT(16'hECA0) )  \reg_rdata_12_0_iv_1[2]  (.A(
        reg_mbxwadrdesc_Z[2]), .B(reg_mbxrcnt_Z[2]), .C(reg_rdata22_Z), 
        .D(reg_rdata19_Z), .Y(reg_rdata_12_0_iv_1_Z[2]));
    CFG4 #( .INIT(16'hEAC0) )  \reg_rdata_12_0_iv_0[2]  (.A(
        reg_mbxradrdesc_Z[2]), .B(reg_mbxwcnt_Z[2]), .C(reg_rdata18_Z), 
        .D(reg_rdata21_Z), .Y(reg_rdata_12_0_iv_0_Z[2]));
    SLE \reg_mbxrdata[13]  (.D(ca_reg_mbxrdata[13]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[13]));
    SLE \reg_sysservstat[14]  (.D(STATUS_net_0_14), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_status_wen), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_sysservstat_Z[14])
        );
    SLE \reg_mbxradrdesc[0]  (.D(dsn_reader_0_APBMaster_PWDATA_0), 
        .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(reg_mbxradrdesc9_Z), .ALn(
        dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        reg_mbxradrdesc_Z[0]));
    CFG4 #( .INIT(16'hFFF8) )  \reg_rdata_12_iv_5[0]  (.A(
        reg_rdata23_Z), .B(reg_sysservuser_Z[0]), .C(
        reg_rdata_12_iv_1_Z[0]), .D(reg_mbxeccstat_m[0]), .Y(
        reg_rdata_12_iv_5_Z[0]));
    SLE ca_clrmbxrdata_upd_r (.D(ca_clrmbxrdata_upd), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(ca_clrmbxrdata_upd_r_Z));
    SLE \reg_mbxrdata[8]  (.D(ca_reg_mbxrdata[8]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[8]));
    GND GND_Z (.Y(GND));
    CFG2 #( .INIT(4'hB) )  apb_serv_busy7_i (.A(reg_sysservreq_Z[1]), 
        .B(ac_reg_req_Z[1]), .Y(apb_serv_busy7_i_Z));
    SLE \ac_calc_mbxrdaddr[2]  (.D(dsn_reader_0_APBMaster_PWDATA_2), 
        .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(ac_calc_mbxrdaddr5_Z), .ALn(
        dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ac_calc_mbxrdaddr_2));
    CFG4 #( .INIT(16'h0080) )  apb_wren (.A(
        dsn_reader_0_APBMaster_PWRITE), .B(
        dsn_reader_0_APBMaster_PENABLE), .C(
        dsn_reader_0_APBMaster_PSELx), .D(PREADY_1_1z), .Y(apb_wren_Z));
    VCC VCC_Z (.Y(VCC));
    CFG3 #( .INIT(8'hF2) )  un1_apb_serv_busy7_1 (.A(ac_reg_req_Z[1]), 
        .B(reg_sysservreq_Z[1]), .C(un1_apb_wren_i), .Y(
        un1_apb_serv_busy7_1_Z));
    SLE apb_serv_busy (.D(apb_serv_busy7_i_Z), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(un1_apb_serv_busy7_1_Z), .ALn(
        dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        apb_serv_busy_Z));
    CFG2 #( .INIT(4'h1) )  un2_ca_clrmbxrdata_upd_pedge_i_0 (.A(
        apb_rdvld8_Z), .B(ca_clrmbxrdata_upd_pedge_Z), .Y(
        un2_ca_clrmbxrdata_upd_pedge_i));
    CFG4 #( .INIT(16'h0400) )  reg_rdata18 (.A(
        dsn_reader_0_APBMaster_PADDR[5]), .B(
        dsn_reader_0_APBMaster_PADDR[4]), .C(
        dsn_reader_0_APBMaster_PADDR[3]), .D(
        dsn_reader_0_APBMaster_PADDR[2]), .Y(reg_rdata18_Z));
    CFG2 #( .INIT(4'h8) )  reg_mbxrcnt9 (.A(apb_wren_Z), .B(
        reg_rdata19_Z), .Y(reg_mbxrcnt9_Z));
    SLE \reg_mbxwdata[0]  (.D(dsn_reader_0_APBMaster_PWDATA_0), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(reg_mbxwdata5_Z), .ALn(dff), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ac_reg_mbxwdata_0));
    SLE \reg_sysservstat[15]  (.D(STATUS_net_0_15), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_status_wen), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_sysservstat_Z[15])
        );
    SLE \reg_mbxwcnt[0]  (.D(dsn_reader_0_APBMaster_PWDATA_0), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(reg_mbxwcnt7_Z), .ALn(dff), .ADn(
        GND), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxwcnt_Z[0]));
    CFG4 #( .INIT(16'hFF02) )  \reg_sysservreq_7[0]  (.A(
        reg_sysservreq_Z[0]), .B(reg_sysservreq30_Z), .C(
        ca_reg_busy_fallpulse_r_RNIKP44B_Z), .D(
        reg_sysservreq_7_2_Z[0]), .Y(reg_sysservreq_7_Z[0]));
    SLE \reg_rdata_r_Z[10]  (.D(reg_rdata_12[10]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[10]));
    CFG2 #( .INIT(4'h8) )  \reg_rdata_12_iv_5_RNO[0]  (.A(
        reg_rdata17_Z), .B(reg_mbxeccstat_Z[0]), .Y(
        reg_mbxeccstat_m[0]));
    SLE \reg_mbxrdata[1]  (.D(ca_reg_mbxrdata[1]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[1]));
    SLE \ac_reg_rcnt[2]  (.D(reg_mbxrcnt_Z[2]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(ac_reg_rcnt_2));
    CFG2 #( .INIT(4'h8) )  \reg_mbxrdata_RNINADV6[31]  (.A(
        reg_rdata20_Z), .B(reg_mbxrdata_Z[31]), .Y(reg_rdata_12[31]));
    SLE \reg_rdata_r_Z[2]  (.D(reg_rdata_12[2]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[2]));
    SLE \reg_mbxrdata[27]  (.D(ca_reg_mbxrdata[27]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[27]));
    CFG4 #( .INIT(16'h8000) )  ac_calc_mbxrdaddr5 (.A(
        dsn_reader_0_APBMaster_PENABLE), .B(
        dsn_reader_0_APBMaster_PSELx), .C(
        dsn_reader_0_APBMaster_PWRITE), .D(reg_rdata21_Z), .Y(
        ac_calc_mbxrdaddr5_Z));
    SLE \reg_rdata_r_Z[8]  (.D(reg_rdata_12[8]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[8]));
    SLE \reg_rdata_r_Z[26]  (.D(reg_rdata_12[26]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[26]));
    CFG2 #( .INIT(4'h8) )  \reg_mbxrdata_RNIM9DV6[30]  (.A(
        reg_rdata20_Z), .B(reg_mbxrdata_Z[30]), .Y(reg_rdata_12[30]));
    SLE \reg_sysservstat[6]  (.D(ca_reg_status[6]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_status_wen), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_sysservstat_Z[6]));
    SLE \reg_sysservreq[0]  (.D(reg_sysservreq_7_Z[0]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(reg_sysservreq_Z[0]));
    SLE \reg_rdata_r_Z[5]  (.D(reg_rdata_12[5]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[5]));
    SLE \reg_rdata_r_Z[22]  (.D(reg_rdata_12[22]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[22]));
    CFG3 #( .INIT(8'hF8) )  \reg_rdata_12_0_iv[5]  (.A(
        reg_mbxrdata_Z[5]), .B(reg_rdata20_Z), .C(
        reg_rdata_12_0_iv_0_Z[5]), .Y(reg_rdata_12[5]));
    SLE \reg_sysservreq[3]  (.D(reg_sysservreq_7_Z[3]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(reg_sysservreq_Z[3]));
    CFG4 #( .INIT(16'hA232) )  \reg_sysservreq_7[3]  (.A(
        reg_sysservreq_Z[3]), .B(reg_sysservreq_7_1[3]), .C(
        ca_reg_busy_fallpulse_r_RNIKP44B_Z), .D(un1_apb_wren_i), .Y(
        reg_sysservreq_7_Z[3]));
    CFG4 #( .INIT(16'hECA0) )  \reg_rdata_12_0_iv[11]  (.A(
        reg_sysservstat_Z[11]), .B(reg_mbxrdata_Z[11]), .C(
        un4_ac_status_rddone_Z), .D(reg_rdata20_Z), .Y(
        reg_rdata_12[11]));
    SLE \reg_mbxeccstat[0]  (.D(ca_reg_mbxecc[0]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren), .ALn(dff), .ADn(VCC)
        , .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxeccstat_Z[0]));
    SLE \reg_sysservreq[1]  (.D(reg_sysservreq_7_Z[1]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(reg_sysservreq_Z[1]));
    CFG2 #( .INIT(4'h8) )  \reg_mbxrdata_RNIL7CV6[20]  (.A(
        reg_rdata20_Z), .B(reg_mbxrdata_Z[20]), .Y(reg_rdata_12[20]));
    SLE \reg_mbxrdata[0]  (.D(ca_reg_mbxrdata[0]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[0]));
    CFG4 #( .INIT(16'h00F1) )  \reg_sysservreq_7_1_0[3]  (.A(
        ca_reg_busy_fallpulse_r_Z), .B(ca_ss_busy), .C(
        ca_ss_busy_fallpulse_1z), .D(reg_sysservreq30_Z), .Y(
        reg_sysservreq_7_1[3]));
    SLE \reg_mbxwcnt[2]  (.D(dsn_reader_0_APBMaster_PWDATA_2), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(reg_mbxwcnt7_Z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxwcnt_Z[2]));
    SLE \reg_rdata_r_Z[7]  (.D(reg_rdata_12[7]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[7]));
    SLE \ac_reg_cmd[0]  (.D(reg_sysservcmd_Z[0]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(ac_reg_cmd_0));
    SLE \reg_sysservstat[11]  (.D(STATUS_net_0_11), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_status_wen), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_sysservstat_Z[11])
        );
    CFG4 #( .INIT(16'hEAC0) )  \reg_rdata_12_0_iv_0[4]  (.A(
        reg_rdata16_Z), .B(un4_ac_status_rddone_Z), .C(
        reg_sysservstat_Z[4]), .D(reg_sysservreq_Z[4]), .Y(
        reg_rdata_12_0_iv_0_Z[4]));
    CFG4 #( .INIT(16'hECA0) )  \reg_rdata_12_0_iv[10]  (.A(
        reg_sysservstat_Z[10]), .B(reg_mbxrdata_Z[10]), .C(
        un4_ac_status_rddone_Z), .D(reg_rdata20_Z), .Y(
        reg_rdata_12[10]));
    SLE \reg_sysservstat[5]  (.D(STATUS_net_0_5), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_status_wen), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_sysservstat_Z[5]));
    CFG2 #( .INIT(4'h8) )  reg_mbxwadrdesc9 (.A(apb_wren_Z), .B(
        reg_rdata22_Z), .Y(reg_mbxwadrdesc9_Z));
    SLE \reg_rdata_r_Z[31]  (.D(reg_rdata_12[31]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[31]));
    SLE \reg_mbxrdata[22]  (.D(ca_reg_mbxrdata[22]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[22]));
    CFG2 #( .INIT(4'h8) )  \reg_mbxrdata_RNISDBV6[18]  (.A(
        reg_rdata20_Z), .B(reg_mbxrdata_Z[18]), .Y(reg_rdata_12[18]));
    SLE \reg_rdata_r_Z[21]  (.D(reg_rdata_12[21]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[21]));
    SLE \reg_mbxwadrdesc[0]  (.D(dsn_reader_0_APBMaster_PWDATA_0), 
        .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(reg_mbxwadrdesc9_Z), .ALn(
        dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        reg_mbxwadrdesc_Z[0]));
    CFG4 #( .INIT(16'h1000) )  reg_rdata16 (.A(
        dsn_reader_0_APBMaster_PADDR[5]), .B(
        dsn_reader_0_APBMaster_PADDR[4]), .C(
        dsn_reader_0_APBMaster_PADDR[3]), .D(
        dsn_reader_0_APBMaster_PADDR[2]), .Y(reg_rdata16_Z));
    CFG2 #( .INIT(4'h8) )  \reg_mbxrdata_RNIRCBV6[17]  (.A(
        reg_rdata20_Z), .B(reg_mbxrdata_Z[17]), .Y(reg_rdata_12[17]));
    SLE \reg_sysservreq[5]  (.D(reg_sysservreq_7_9_1_Z), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(
        ca_reg_busy_fallpulse_r_RNIKP44B_Z), .ALn(dff), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_sysservreq_Z[5]));
    CFG3 #( .INIT(8'h01) )  ca_reg_busy_fallpulse_r_RNIKP44B (.A(
        ca_reg_busy_fallpulse_r_Z), .B(ca_ss_busy_fallpulse_1z), .C(
        reg_sysservreq30_Z), .Y(ca_reg_busy_fallpulse_r_RNIKP44B_Z));
    CFG2 #( .INIT(4'h7) )  ac_mbxwdata_upd8_i (.A(ca_clrmbxwdata_upd), 
        .B(ac_mbxwdata_upd_1z), .Y(ac_mbxwdata_upd8_i_Z));
    SLE \ca_mbx_ren_r3[0]  (.D(ca_mbx_ren_r2_Z[0]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(ca_mbx_ren_r3_Z[0]));
    SLE \ca_mbx_ren_r4[0]  (.D(ca_mbx_ren_r3_Z[0]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(ca_mbx_ren_r4));
    CFG4 #( .INIT(16'hEAC0) )  \reg_rdata_12_0_iv_0[1]  (.A(
        reg_rdata23_Z), .B(reg_rdata17_Z), .C(reg_mbxeccstat_Z[1]), .D(
        reg_sysservuser_Z[1]), .Y(reg_rdata_12_0_iv_0_Z[1]));
    SLE \reg_mbxrcnt[0]  (.D(dsn_reader_0_APBMaster_PWDATA_0), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(reg_mbxrcnt9_Z), .ALn(dff), .ADn(
        GND), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrcnt_Z[0]));
    SLE \reg_rdata_r_Z[23]  (.D(reg_rdata_12[23]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[23]));
    SLE \reg_sysservstat[3]  (.D(STATUS_net_0_3), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_status_wen), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_sysservstat_Z[3]));
    SLE \reg_mbxrdata[17]  (.D(ca_reg_mbxrdata[17]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[17]));
    SLE \reg_rdata_r_Z[9]  (.D(reg_rdata_12[9]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[9]));
    SLE \reg_rdata_r_Z[6]  (.D(reg_rdata_12[6]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[6]));
    SLE ac_mbxrdata_upd (.D(ca_clrmbxrdata_upd_pedge_Z), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(un2_ca_clrmbxrdata_upd_pedge_Z), 
        .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ac_mbxrdata_upd_1z));
    CFG4 #( .INIT(16'hEAC0) )  \reg_rdata_12_0_iv_0[3]  (.A(
        reg_rdata16_Z), .B(un4_ac_status_rddone_Z), .C(
        reg_sysservstat_Z[3]), .D(reg_sysservreq_Z[3]), .Y(
        reg_rdata_12_0_iv_0_Z[3]));
    CFG2 #( .INIT(4'h4) )  reg_sysservreq_7_5_1 (.A(un1_apb_wren_i), 
        .B(ca_sysserv_inprog), .Y(reg_sysservreq_7_5_1_Z));
    SLE apb_rdvld (.D(apb_rdvld8_i_0), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), 
        .EN(un2_ca_clrmbxrdata_upd_pedge_Z), .ALn(dff), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(apb_rdvld_Z));
    CFG4 #( .INIT(16'hECA0) )  \reg_rdata_12_iv_2[0]  (.A(
        reg_mbxwadrdesc_Z[0]), .B(reg_mbxrcnt_Z[0]), .C(reg_rdata22_Z), 
        .D(reg_rdata19_Z), .Y(reg_rdata_12_iv_2_Z[0]));
    CFG3 #( .INIT(8'hF4) )  PREADY_1_1 (.A(main_curr_state[2]), .B(
        main_curr_state[1]), .C(ca_ff_inprog), .Y(PREADY_1_1_Z));
    SLE \reg_sysservstat[9]  (.D(ca_reg_status[9]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_status_wen), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_sysservstat_Z[9]));
    SLE \reg_sysservreq[2]  (.D(reg_sysservreq_7_Z[2]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(reg_sysservreq_Z[2]));
    SLE ca_reg_busy_r (.D(ca_reg_busy), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), 
        .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), 
        .Q(ca_reg_busy_r_Z));
    SLE \reg_sysservcmd[0]  (.D(dsn_reader_0_APBMaster_PWDATA_0), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(reg_sysservcmd8_Z), .ALn(dff), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        reg_sysservcmd_Z[0]));
    SLE \reg_rdata_r_Z[30]  (.D(reg_rdata_12[30]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[30]));
    SLE \reg_mbxrcnt[2]  (.D(dsn_reader_0_APBMaster_PWDATA_2), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(reg_mbxrcnt9_Z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrcnt_Z[2]));
    SLE \reg_mbxrdata[6]  (.D(ca_reg_mbxrdata[6]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[6]));
    SLE \reg_mbxrdata[12]  (.D(ca_reg_mbxrdata[12]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[12]));
    CFG4 #( .INIT(16'hF0F8) )  PREADY_1_2 (.A(ac_reg_req_0), .B(
        hold_pready21), .C(PREADY_1_1_Z), .D(do_mbxwr), .Y(
        PREADY_1_2_Z));
    CFG3 #( .INIT(8'h0E) )  \reg_sysservuser_6_iv_i[1]  (.A(
        reg_sysservuser_Z[1]), .B(ca_clrmbxrdata_upd_pedge_Z), .C(
        apb_rdvld8_Z), .Y(reg_sysservuser_6_iv_i_Z[1]));
    CFG2 #( .INIT(4'h1) )  reg_mbxwdata5_1 (.A(
        dsn_reader_0_APBMaster_PADDR[2]), .B(
        dsn_reader_0_APBMaster_PADDR[4]), .Y(reg_rdata21_1));
    SLE \reg_mbxrdata[2]  (.D(ca_reg_mbxrdata[2]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[2]));
    SLE \reg_mbxeccstat[1]  (.D(ca_reg_mbxecc[1]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren), .ALn(dff), .ADn(VCC)
        , .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxeccstat_Z[1]));
    CFG3 #( .INIT(8'hF8) )  \reg_rdata_12_0_iv[3]  (.A(
        reg_mbxrdata_Z[3]), .B(reg_rdata20_Z), .C(
        reg_rdata_12_0_iv_0_Z[3]), .Y(reg_rdata_12[3]));
    CFG4 #( .INIT(16'h4000) )  reg_rdata22 (.A(
        dsn_reader_0_APBMaster_PADDR[5]), .B(
        dsn_reader_0_APBMaster_PADDR[4]), .C(
        dsn_reader_0_APBMaster_PADDR[3]), .D(
        dsn_reader_0_APBMaster_PADDR[2]), .Y(reg_rdata22_Z));
    CFG2 #( .INIT(4'h8) )  \reg_mbxrdata_RNIUGCV6[29]  (.A(
        reg_rdata20_Z), .B(reg_mbxrdata_Z[29]), .Y(reg_rdata_12[29]));
    SLE \reg_mbxradrdesc[2]  (.D(dsn_reader_0_APBMaster_PWDATA_2), 
        .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(reg_mbxradrdesc9_Z), .ALn(
        dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        reg_mbxradrdesc_Z[2]));
    SLE \reg_rdata_r_Z[20]  (.D(reg_rdata_12[20]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[20]));
    CFG4 #( .INIT(16'h0004) )  reg_rdata17 (.A(
        dsn_reader_0_APBMaster_PADDR[5]), .B(
        dsn_reader_0_APBMaster_PADDR[4]), .C(
        dsn_reader_0_APBMaster_PADDR[3]), .D(
        dsn_reader_0_APBMaster_PADDR[2]), .Y(reg_rdata17_Z));
    SLE \reg_sysservuser[1]  (.D(reg_sysservuser_6_iv_i_Z[1]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(reg_sysservuser_Z[1]));
    SLE \ca_mbx_ren_r2[0]  (.D(ca_mbx_ren_r1_Z[0]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(ca_mbx_ren_r2_Z[0]));
    SLE \ac_reg_wcnt[0]  (.D(reg_mbxwcnt_Z[0]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(ac_reg_wcnt_0));
    CFG4 #( .INIT(16'h2000) )  reg_rdata20 (.A(
        dsn_reader_0_APBMaster_PADDR[5]), .B(
        dsn_reader_0_APBMaster_PADDR[4]), .C(
        dsn_reader_0_APBMaster_PADDR[3]), .D(
        dsn_reader_0_APBMaster_PADDR[2]), .Y(reg_rdata20_Z));
    CFG2 #( .INIT(4'h8) )  \reg_mbxrdata_RNIQCCV6[25]  (.A(
        reg_rdata20_Z), .B(reg_mbxrdata_Z[25]), .Y(reg_rdata_12[25]));
    CFG4 #( .INIT(16'h0100) )  reg_rdata21 (.A(
        dsn_reader_0_APBMaster_PADDR[2]), .B(
        dsn_reader_0_APBMaster_PADDR[4]), .C(
        dsn_reader_0_APBMaster_PADDR[3]), .D(
        dsn_reader_0_APBMaster_PADDR[5]), .Y(reg_rdata21_Z));
    CFG4 #( .INIT(16'hEAC0) )  \reg_rdata_12_0_iv_1[1]  (.A(
        reg_rdata16_Z), .B(un4_ac_status_rddone_Z), .C(
        reg_sysservstat_Z[1]), .D(reg_sysservreq_Z[1]), .Y(
        reg_rdata_12_0_iv_1_Z[1]));
    CFG4 #( .INIT(16'h0010) )  un4_ac_status_rddone (.A(
        dsn_reader_0_APBMaster_PADDR[5]), .B(
        dsn_reader_0_APBMaster_PADDR[4]), .C(
        dsn_reader_0_APBMaster_PADDR[3]), .D(
        dsn_reader_0_APBMaster_PADDR[2]), .Y(un4_ac_status_rddone_Z));
    SLE ac_mbxwdata_upd (.D(ac_mbxwdata_upd8_i_Z), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(un1_reg_mbxwdata5_Z), .ALn(dff), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ac_mbxwdata_upd_1z));
    SLE \ca_mbx_ren_r1[0]  (.D(ca_mbx_ren), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(ca_mbx_ren_r1_Z[0]));
    CFG4 #( .INIT(16'hA820) )  \reg_sysservreq_7_2[0]  (.A(
        ca_reg_busy_fallpulse_r_RNIKP44B_Z), .B(un1_apb_wren_i), .C(
        reg_sysservreq_Z[0]), .D(dsn_reader_0_APBMaster_PWDATA_0), .Y(
        reg_sysservreq_7_2_Z[0]));
    CFG4 #( .INIT(16'hEAC0) )  \reg_rdata_12_0_iv_2[2]  (.A(
        reg_sysservcmd_Z[2]), .B(reg_sysservreq_Z[2]), .C(
        reg_rdata16_Z), .D(reg_rdata14_Z), .Y(reg_rdata_12_0_iv_2_Z[2])
        );
    SLE \reg_mbxrdata[3]  (.D(ca_reg_mbxrdata[3]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[3]));
    SLE \reg_sysservstat[4]  (.D(STATUS_net_0_4), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_status_wen), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_sysservstat_Z[4]));
    CFG2 #( .INIT(4'h4) )  ca_ss_busy_fallpulse (.A(ca_ss_busy), .B(
        ca_ss_busy_r_Z), .Y(ca_ss_busy_fallpulse_1z));
    SLE \ac_calc_mbxwraddr[0]  (.D(dsn_reader_0_APBMaster_PWDATA_0), 
        .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(ac_calc_mbxwraddr5_Z), .ALn(
        dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ac_calc_mbxwraddr_0));
    CFG4 #( .INIT(16'hC080) )  reg_sysservreq30_0_0 (.A(ca_ff_inprog), 
        .B(ssi_next_state26), .C(sync_out_ack), .D(ca_sysserv_inprog), 
        .Y(reg_sysservreq30_0));
    SLE \reg_rdata_r_Z[19]  (.D(reg_rdata_12[19]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[19]));
    CFG4 #( .INIT(16'h8000) )  reg_mbxwdata5 (.A(
        dsn_reader_0_APBMaster_PADDR[5]), .B(
        dsn_reader_0_APBMaster_PADDR[3]), .C(reg_rdata21_1), .D(
        apb_wren_Z), .Y(reg_mbxwdata5_Z));
    CFG2 #( .INIT(4'h8) )  \reg_mbxrdata_RNIQBBV6[16]  (.A(
        reg_rdata20_Z), .B(reg_mbxrdata_Z[16]), .Y(reg_rdata_12[16]));
    CFG2 #( .INIT(4'h4) )  ca_reg_busy_fallpulse (.A(ca_reg_busy), .B(
        ca_reg_busy_r_Z), .Y(ca_reg_busy_fallpulse_Z));
    CFG4 #( .INIT(16'hEAC0) )  \reg_rdata_12_iv_1[0]  (.A(
        reg_mbxradrdesc_Z[0]), .B(reg_mbxwcnt_Z[0]), .C(reg_rdata18_Z), 
        .D(reg_rdata21_Z), .Y(reg_rdata_12_iv_1_Z[0]));
    SLE \reg_sysservuser[0]  (.D(apb_serv_busy_Z), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(un2_ca_clrmbxrdata_upd_pedge_i), 
        .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        reg_sysservuser_Z[0]));
    SLE \ac_calc_mbxwraddr[2]  (.D(dsn_reader_0_APBMaster_PWDATA_2), 
        .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(ac_calc_mbxwraddr5_Z), .ALn(
        dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ac_calc_mbxwraddr_2));
    CFG4 #( .INIT(16'hECA0) )  \reg_rdata_12_0_iv[7]  (.A(
        reg_sysservstat_Z[7]), .B(reg_mbxrdata_Z[7]), .C(
        un4_ac_status_rddone_Z), .D(reg_rdata20_Z), .Y(reg_rdata_12[7])
        );
    SLE \reg_rdata_r_Z[17]  (.D(reg_rdata_12[17]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[17]));
    CFG4 #( .INIT(16'hBA30) )  \reg_sysservreq_7[1]  (.A(
        reg_sysservreq_7_5_1_Z), .B(reg_sysservreq_7_1_Z[1]), .C(
        reg_sysservreq_Z[1]), .D(ca_reg_busy_fallpulse_r_RNIKP44B_Z), 
        .Y(reg_sysservreq_7_Z[1]));
    SLE \reg_sysservstat[13]  (.D(STATUS_net_0_13), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_status_wen), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_sysservstat_Z[13])
        );
    SLE \reg_mbxrdata[25]  (.D(ca_reg_mbxrdata[25]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[25]));
    SLE \reg_rdata_r_Z[0]  (.D(reg_rdata_12[0]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[0]));
    SLE \reg_sysservcmd[2]  (.D(dsn_reader_0_APBMaster_PWDATA_2), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(reg_sysservcmd8_Z), .ALn(dff), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        reg_sysservcmd_Z[2]));
    CFG3 #( .INIT(8'h80) )  ac_status_rddone (.A(apb_rdvld_Z), .B(
        un4_ac_status_rddone_Z), .C(apb_rden_1z), .Y(
        ac_status_rddone_1z));
    SLE \reg_mbxrdata[21]  (.D(ca_reg_mbxrdata[21]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[21]));
    CFG4 #( .INIT(16'hA080) )  reg_sysservreq30 (.A(reg_sysservreq30_0)
        , .B(hold_pready23), .C(PREADY_1_1z), .D(ca_main_reg_wen), .Y(
        reg_sysservreq30_Z));
    SLE \reg_rdata_r_Z[18]  (.D(reg_rdata_12[18]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[18]));
    SLE \reg_rdata_r_Z[14]  (.D(reg_rdata_12[14]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[14]));
    SLE \reg_rdata_r_Z[1]  (.D(reg_rdata_12[1]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(apb_rden_1z), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_rdata_r[1]));
    SLE \reg_mbxwadrdesc[2]  (.D(dsn_reader_0_APBMaster_PWDATA_2), 
        .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(reg_mbxwadrdesc9_Z), .ALn(
        dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        reg_mbxwadrdesc_Z[2]));
    CFG2 #( .INIT(4'h8) )  \reg_mbxrdata_RNIRDCV6[26]  (.A(
        reg_rdata20_Z), .B(reg_mbxrdata_Z[26]), .Y(reg_rdata_12[26]));
    SLE \reg_mbxrdata[20]  (.D(ca_reg_mbxrdata[20]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ca_mbx_ren_r4), .ALn(dff), .ADn(
        VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(reg_mbxrdata_Z[20]));
    
endmodule


module CoreSysServices_PF_SSIIF_Z6(
       ca_reg_status,
       ssi_curr_state_0,
       ssi_next_state_m2_0,
       STATUS_net_0,
       CMD_0,
       CMD_2,
       CMD_6,
       CMD_15,
       un10_command_i_0,
       un10_command_i_2,
       ca_ss_busy,
       request,
       un1_ssi_next_state28_1z,
       cs_req_1_sqmuxa_1z,
       ca_status_wen,
       ffnontimed_inprog,
       ssi_next_state26,
       ssi_trans_done,
       ssi_curr_state_2_1,
       sync_out_ack,
       ssi_next_state27,
       calc_mbxwraddr7,
       REQ,
       hold_pready23,
       BKIF_INIT_r_1z,
       ca_ss_busy_fallpulse,
       PF_CLK_DIV_C0_0_CLK_OUT,
       dff,
       SS_BUSY_SYNC_falledge_1z
    );
output [9:6] ca_reg_status;
output ssi_curr_state_0;
input  ssi_next_state_m2_0;
input  [9:6] STATUS_net_0;
output CMD_0;
output CMD_2;
output CMD_6;
output CMD_15;
input  un10_command_i_0;
input  un10_command_i_2;
input  ca_ss_busy;
input  request;
output un1_ssi_next_state28_1z;
output cs_req_1_sqmuxa_1z;
output ca_status_wen;
input  ffnontimed_inprog;
output ssi_next_state26;
output ssi_trans_done;
output ssi_curr_state_2_1;
input  sync_out_ack;
output ssi_next_state27;
input  calc_mbxwraddr7;
output REQ;
input  hold_pready23;
output BKIF_INIT_r_1z;
input  ca_ss_busy_fallpulse;
input  PF_CLK_DIV_C0_0_CLK_OUT;
input  dff;
output SS_BUSY_SYNC_falledge_1z;

    wire [15:15] SS_CMD_RNO_Z;
    wire [9:6] BKIF_REG_STATUS_r_Z;
    wire [2:0] ssi_curr_state;
    wire [2:2] ssi_next_state;
    wire VCC, GND, N_373, ssi_curr_state_2_i, cs_cmd_0_sqmuxa_Z, 
        un1_cs_cmd_0_sqmuxa_Z, ssi_next_state25, N_442, N_441, N_440, 
        N_439, N_438, N_437, N_436, N_435, N_434, N_433, N_432, N_431, 
        N_292;
    
    SLE \FSM_WITH_ONEHOT.ssi_curr_state[1]  (.D(un1_cs_cmd_0_sqmuxa_Z), 
        .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(ssi_curr_state_0));
    CFG3 #( .INIT(8'h04) )  \FSM_WITH_ONEHOT.ssi_next_state27  (.A(
        ssi_curr_state_0), .B(ssi_curr_state[2]), .C(ssi_curr_state[0])
        , .Y(ssi_next_state27));
    CFG3 #( .INIT(8'h40) )  BKIF_SSITRANS_DONE (.A(ssi_curr_state_0), 
        .B(ssi_curr_state[2]), .C(ssi_curr_state[0]), .Y(
        ssi_trans_done));
    SLE \BKIF_REG_STATUS_r[8]  (.D(STATUS_net_0[8]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ssi_next_state27), .ALn(dff), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        BKIF_REG_STATUS_r_Z[8]));
    CFG3 #( .INIT(8'hAC) )  \BKIF_REG_STATUS[8]  (.A(STATUS_net_0[8]), 
        .B(BKIF_REG_STATUS_r_Z[8]), .C(ssi_next_state27), .Y(
        ca_reg_status[8]));
    SLE \SS_CMD[0]  (.D(un10_command_i_0), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(cs_cmd_0_sqmuxa_Z), .ALn(dff), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(CMD_0));
    SLE SS_REQ (.D(N_373), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(
        ssi_curr_state_2_i), .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(GND), 
        .LAT(GND), .Q(REQ));
    CFG2 #( .INIT(4'h7) )  SS_REQ_RNO (.A(ssi_curr_state_0), .B(
        sync_out_ack), .Y(N_373));
    CFG2 #( .INIT(4'hE) )  un1_ssi_next_state28 (.A(ssi_next_state26), 
        .B(ssi_trans_done), .Y(un1_ssi_next_state28_1z));
    CFG2 #( .INIT(4'hE) )  un1_cs_cmd_0_sqmuxa (.A(cs_cmd_0_sqmuxa_Z), 
        .B(cs_req_1_sqmuxa_1z), .Y(un1_cs_cmd_0_sqmuxa_Z));
    CFG3 #( .INIT(8'hAC) )  \BKIF_REG_STATUS[7]  (.A(STATUS_net_0[7]), 
        .B(BKIF_REG_STATUS_r_Z[7]), .C(ssi_next_state27), .Y(
        ca_reg_status[7]));
    CFG2 #( .INIT(4'h8) )  BKIF_STATUS_WEN (.A(ssi_next_state27), .B(
        SS_BUSY_SYNC_falledge_1z), .Y(ca_status_wen));
    SLE \BKIF_REG_STATUS_r[6]  (.D(STATUS_net_0[6]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ssi_next_state27), .ALn(dff), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        BKIF_REG_STATUS_r_Z[6]));
    CFG2 #( .INIT(4'h2) )  cs_req_1_sqmuxa (.A(ssi_next_state26), .B(
        sync_out_ack), .Y(cs_req_1_sqmuxa_1z));
    SLE \SS_CMD[15]  (.D(SS_CMD_RNO_Z[15]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(cs_cmd_0_sqmuxa_Z), .ALn(dff), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(CMD_15));
    SLE BKIF_INIT_r (.D(hold_pready23), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), 
        .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), 
        .Q(BKIF_INIT_r_1z));
    CFG3 #( .INIT(8'h10) )  \FSM_WITH_ONEHOT.ssi_next_state25  (.A(
        ssi_curr_state_0), .B(ssi_curr_state[2]), .C(ssi_curr_state[0])
        , .Y(ssi_next_state25));
    CFG2 #( .INIT(4'h2) )  \SS_CMD_RNO[15]  (.A(calc_mbxwraddr7), .B(
        ffnontimed_inprog), .Y(SS_CMD_RNO_Z[15]));
    SLE \FSM_WITH_ONEHOT.ssi_curr_state[2]  (.D(ssi_next_state[2]), 
        .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(ssi_curr_state[2]));
    CFG3 #( .INIT(8'h20) )  cs_cmd_0_sqmuxa (.A(request), .B(
        ca_ss_busy), .C(ssi_next_state25), .Y(cs_cmd_0_sqmuxa_Z));
    GND GND_Z (.Y(GND));
    VCC VCC_Z (.Y(VCC));
    SLE \FSM_WITH_ONEHOT.ssi_curr_state[0]  (.D(ssi_next_state_m2_0), 
        .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(ssi_curr_state[0]));
    SLE \SS_CMD[2]  (.D(un10_command_i_2), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(cs_cmd_0_sqmuxa_Z), .ALn(dff), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(CMD_2));
    SLE SS_BUSY_SYNC_falledge (.D(ca_ss_busy_fallpulse), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(SS_BUSY_SYNC_falledge_1z));
    CFG4 #( .INIT(16'h88F0) )  \FSM_WITH_ONEHOT.ssi_next_state[2]  (.A(
        sync_out_ack), .B(ssi_next_state26), .C(ssi_next_state27), .D(
        un1_ssi_next_state28_1z), .Y(ssi_next_state[2]));
    CFG2 #( .INIT(4'hD) )  \un1_FSM_WITH_ONEHOT.ssi_curr_state_2_1  (
        .A(ssi_curr_state[0]), .B(ssi_curr_state[2]), .Y(
        ssi_curr_state_2_1));
    CFG3 #( .INIT(8'hAC) )  \BKIF_REG_STATUS[9]  (.A(STATUS_net_0[9]), 
        .B(BKIF_REG_STATUS_r_Z[9]), .C(ssi_next_state27), .Y(
        ca_reg_status[9]));
    SLE \BKIF_REG_STATUS_r[7]  (.D(STATUS_net_0[7]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ssi_next_state27), .ALn(dff), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        BKIF_REG_STATUS_r_Z[7]));
    CFG4 #( .INIT(16'h005D) )  SS_REQ_RNO_0 (.A(ssi_next_state25), .B(
        request), .C(ca_ss_busy), .D(ssi_curr_state_2_1), .Y(
        ssi_curr_state_2_i));
    SLE \BKIF_REG_STATUS_r[9]  (.D(STATUS_net_0[9]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(ssi_next_state27), .ALn(dff), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        BKIF_REG_STATUS_r_Z[9]));
    CFG3 #( .INIT(8'hAC) )  \BKIF_REG_STATUS[6]  (.A(STATUS_net_0[6]), 
        .B(BKIF_REG_STATUS_r_Z[6]), .C(ssi_next_state27), .Y(
        ca_reg_status[6]));
    SLE \SS_CMD[6]  (.D(calc_mbxwraddr7), .CLK(PF_CLK_DIV_C0_0_CLK_OUT)
        , .EN(cs_cmd_0_sqmuxa_Z), .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(CMD_6));
    CFG3 #( .INIT(8'h20) )  \FSM_WITH_ONEHOT.ssi_next_state26  (.A(
        ssi_curr_state_0), .B(ssi_curr_state[2]), .C(ssi_curr_state[0])
        , .Y(ssi_next_state26));
    
endmodule


module CoreSysServices_PF_MBXIF_Z7(
       ca_reg_mbxecc,
       MAILBOX_ECC_net_0,
       ca_reg_mbxrdata,
       MAILBOX_RDATA_net_0,
       ac_reg_mbxwdata_2,
       ac_reg_mbxwdata_0,
       calc_mbxwraddr,
       calc_mbxrdaddr,
       MAILBOX_WDATA_0,
       MAILBOX_WDATA_29,
       MAILBOX_WDATA_2,
       MAILBOX_ADDR,
       BKIF_HOLD_READY,
       calc_mbxrdaddre,
       N_322,
       ac_mbxwdata_upd,
       BKIF_MBXRD_INIT_pedge,
       BKIF_MBXWR_DONE,
       calc_mbxwraddr7,
       ca_sysserv_inprog,
       BKIF_MBXWRREQ_DONE,
       BKIF_MBXRD_DONE,
       mbxrd_done_NE,
       BKIF_MBXWR_INIT_pedge,
       ac_mbxrdata_upd,
       ca_mbx_ren,
       ca_clrmbxrdata_upd,
       PF_CLK_DIV_C0_0_CLK_OUT,
       dff,
       ca_clrmbxwdata_upd_i,
       ca_clrmbxwdata_upd
    );
output [1:0] ca_reg_mbxecc;
input  [1:0] MAILBOX_ECC_net_0;
output [31:0] ca_reg_mbxrdata;
input  [31:0] MAILBOX_RDATA_net_0;
input  ac_reg_mbxwdata_2;
input  ac_reg_mbxwdata_0;
input  [8:0] calc_mbxwraddr;
input  [8:0] calc_mbxrdaddr;
output MAILBOX_WDATA_0;
output MAILBOX_WDATA_29;
output MAILBOX_WDATA_2;
output [8:0] MAILBOX_ADDR;
output BKIF_HOLD_READY;
output calc_mbxrdaddre;
input  N_322;
input  ac_mbxwdata_upd;
input  BKIF_MBXRD_INIT_pedge;
output BKIF_MBXWR_DONE;
input  calc_mbxwraddr7;
input  ca_sysserv_inprog;
input  BKIF_MBXWRREQ_DONE;
output BKIF_MBXRD_DONE;
input  mbxrd_done_NE;
input  BKIF_MBXWR_INIT_pedge;
input  ac_mbxrdata_upd;
output ca_mbx_ren;
output ca_clrmbxrdata_upd;
input  PF_CLK_DIV_C0_0_CLK_OUT;
input  dff;
output ca_clrmbxwdata_upd_i;
output ca_clrmbxwdata_upd;

    wire [29:0] cm_wdata_Z;
    wire [3:0] mbx_curr_state;
    wire [8:0] cm_addr_Z;
    wire [2:0] mbx_next_state_i_0;
    wire BKIF_RDHOLD_READY_Z, GND, mbx_rdhold_ready, VCC, 
        cm_wdata_1_sqmuxa_Z, mbx_rdhold_ready_1_sqmuxa_Z, cm_read, 
        BKIF_MBXRDATA_NXTREQ_r_Z, N_112_i, N_110_i, N_108_i, N_106_i, 
        mbx_curr_state_2_i, N_141_i_2, un1_BKIF_HOLD_READY_i, 
        BKIF_MBXWR_DONE_i_1, N_140_i, mbx_next_state30, N_116, N_80_1, 
        N_120, un1_BKIF_MBXWDATA_NXTREQ, N_7_mux, mbx_wrinprog14, 
        mbx_wrinprog21, N_8_mux, N_123, N_141_i, N_128, N_5, 
        mbx_curr_state_2_0, N_149;
    
    CFG3 #( .INIT(8'hB8) )  \cm_addr[1]  (.A(calc_mbxrdaddr[1]), .B(
        mbx_curr_state[0]), .C(calc_mbxwraddr[1]), .Y(cm_addr_Z[1]));
    CFG2 #( .INIT(4'h2) )  mbx_rdhold_ready_1_sqmuxa (.A(
        mbx_wrinprog21), .B(mbx_next_state30), .Y(
        mbx_rdhold_ready_1_sqmuxa_Z));
    SLE \MBX_ADDR[0]  (.D(cm_addr_Z[0]), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), 
        .EN(mbx_curr_state_2_i), .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(MAILBOX_ADDR[0]));
    CFG3 #( .INIT(8'hB8) )  \cm_addr[8]  (.A(calc_mbxrdaddr[8]), .B(
        mbx_curr_state[0]), .C(calc_mbxwraddr[8]), .Y(cm_addr_Z[8]));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[10]  (.A(
        MAILBOX_RDATA_net_0[10]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[10]));
    CFG4 #( .INIT(16'hFEEE) )  \FSM_WITH_ONEHOT.mbx_next_state_i_0[1]  
        (.A(N_141_i_2), .B(BKIF_MBXWR_DONE_i_1), .C(mbx_curr_state[2]), 
        .D(mbx_curr_state[3]), .Y(mbx_next_state_i_0[1]));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXWR_DONE_1_0_a2_1[2]  (.A(
        mbx_curr_state[0]), .B(mbx_curr_state[1]), .Y(
        BKIF_MBXWR_DONE_i_1));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[12]  (.A(
        MAILBOX_RDATA_net_0[12]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[12]));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[24]  (.A(
        MAILBOX_RDATA_net_0[24]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[24]));
    CFG3 #( .INIT(8'hD0) )  BKIF_HOLD_READY_0 (.A(N_5), .B(
        mbx_curr_state[3]), .C(un1_BKIF_HOLD_READY_i), .Y(N_149));
    SLE MBX_READ (.D(cm_read), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), 
        .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ca_mbx_ren));
    CFG3 #( .INIT(8'hC4) )  \mbx_rdhold_ready.m4  (.A(mbx_next_state30)
        , .B(mbx_curr_state[0]), .C(mbx_curr_state[1]), .Y(N_8_mux));
    CFG3 #( .INIT(8'hB8) )  \cm_addr[0]  (.A(calc_mbxrdaddr[0]), .B(
        mbx_curr_state[0]), .C(calc_mbxwraddr[0]), .Y(cm_addr_Z[0]));
    SLE MBX_WRITE (.D(cm_wdata_1_sqmuxa_Z), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(ca_clrmbxwdata_upd));
    CFG4 #( .INIT(16'h0B08) )  
        \FSM_WITH_ONEHOT.un1_BKIF_MBXWDATA_NXTREQ  (.A(ac_mbxwdata_upd)
        , .B(ca_sysserv_inprog), .C(ca_clrmbxwdata_upd), .D(N_322), .Y(
        un1_BKIF_MBXWDATA_NXTREQ));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[13]  (.A(
        MAILBOX_RDATA_net_0[13]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[13]));
    CFG2 #( .INIT(4'h6) )  mbx_rdinprog_0_x2 (.A(mbx_curr_state[3]), 
        .B(mbx_curr_state[2]), .Y(N_140_i));
    SLE BKIF_MBXRDATA_CLRREQ (.D(mbx_rdhold_ready_1_sqmuxa_Z), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(ca_clrmbxrdata_upd));
    CFG4 #( .INIT(16'h3323) )  
        \FSM_WITH_ONEHOT.mbx_next_state_i_a5[2]  (.A(mbx_curr_state[0])
        , .B(N_80_1), .C(BKIF_MBXRD_INIT_pedge), .D(
        BKIF_MBXWR_INIT_pedge), .Y(N_128));
    CFG4 #( .INIT(16'hABA8) )  BKIF_HOLD_READY_u (.A(
        BKIF_RDHOLD_READY_Z), .B(N_140_i), .C(N_141_i), .D(N_149), .Y(
        BKIF_HOLD_READY));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[1]  (.A(
        MAILBOX_RDATA_net_0[1]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[1]));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[18]  (.A(
        MAILBOX_RDATA_net_0[18]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[18]));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[20]  (.A(
        MAILBOX_RDATA_net_0[20]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[20]));
    CFG2 #( .INIT(4'hE) )  MBX_READ_RNIP2O62 (.A(BKIF_MBXRD_INIT_pedge)
        , .B(ca_mbx_ren), .Y(calc_mbxrdaddre));
    CFG4 #( .INIT(16'h0213) )  
        \FSM_WITH_ONEHOT.mbx_next_state_i_a5[0]  (.A(mbx_curr_state[1])
        , .B(N_80_1), .C(BKIF_MBXWRREQ_DONE), .D(BKIF_MBXWR_INIT_pedge)
        , .Y(N_123));
    CFG4 #( .INIT(16'h0007) )  \FSM_WITH_ONEHOT.mbx_curr_state_RNO[2]  
        (.A(mbx_curr_state[3]), .B(N_120), .C(mbx_next_state_i_0[2]), 
        .D(N_128), .Y(N_110_i));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[22]  (.A(
        MAILBOX_RDATA_net_0[22]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[22]));
    CFG2 #( .INIT(4'h8) )  \cm_wdata[29]  (.A(cm_wdata_1_sqmuxa_Z), .B(
        calc_mbxwraddr7), .Y(cm_wdata_Z[29]));
    CFG3 #( .INIT(8'hB8) )  \cm_addr[7]  (.A(calc_mbxrdaddr[7]), .B(
        mbx_curr_state[0]), .C(calc_mbxwraddr[7]), .Y(cm_addr_Z[7]));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[23]  (.A(
        MAILBOX_RDATA_net_0[23]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[23]));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXECC[1]  (.A(MAILBOX_ECC_net_0[1]), 
        .B(mbx_wrinprog21), .Y(ca_reg_mbxecc[1]));
    CFG3 #( .INIT(8'hB8) )  \cm_addr[6]  (.A(calc_mbxrdaddr[6]), .B(
        mbx_curr_state[0]), .C(calc_mbxwraddr[6]), .Y(cm_addr_Z[6]));
    CFG2 #( .INIT(4'hE) )  mbx_wrinprog_i_1 (.A(mbx_curr_state[3]), .B(
        mbx_curr_state[2]), .Y(N_80_1));
    CFG4 #( .INIT(16'h0D0F) )  \FSM_WITH_ONEHOT.mbx_curr_state_RNO[1]  
        (.A(mbx_curr_state[3]), .B(mbx_curr_state[1]), .C(
        mbx_next_state_i_0[1]), .D(N_116), .Y(N_108_i));
    CFG4 #( .INIT(16'h0040) )  \BKIF_MBXWR_DONE_1_0_a2[1]  (.A(
        mbx_curr_state[3]), .B(mbx_curr_state[0]), .C(
        mbx_curr_state[2]), .D(mbx_curr_state[1]), .Y(cm_read));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[7]  (.A(
        MAILBOX_RDATA_net_0[7]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[7]));
    SLE \FSM_WITH_ONEHOT.mbx_curr_state[1]  (.D(N_108_i), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(mbx_curr_state[1]));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[19]  (.A(
        MAILBOX_RDATA_net_0[19]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[19]));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[28]  (.A(
        MAILBOX_RDATA_net_0[28]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[28]));
    CFG4 #( .INIT(16'hF0F1) )  un1_BKIF_HOLD_READY (.A(
        mbx_curr_state[3]), .B(mbx_curr_state[2]), .C(
        BKIF_MBXWR_INIT_pedge), .D(N_141_i_2), .Y(
        un1_BKIF_HOLD_READY_i));
    SLE \MBX_ADDR[5]  (.D(cm_addr_Z[5]), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), 
        .EN(mbx_curr_state_2_i), .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(MAILBOX_ADDR[5]));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[2]  (.A(
        MAILBOX_RDATA_net_0[2]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[2]));
    CFG1 #( .INIT(2'h1) )  MBX_WRITE_RNIOA4D (.A(ca_clrmbxwdata_upd), 
        .Y(ca_clrmbxwdata_upd_i));
    SLE \MBX_ADDR[2]  (.D(cm_addr_Z[2]), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), 
        .EN(mbx_curr_state_2_i), .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(MAILBOX_ADDR[2]));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[16]  (.A(
        MAILBOX_RDATA_net_0[16]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[16]));
    CFG4 #( .INIT(16'hFDF8) )  \FSM_WITH_ONEHOT.mbx_next_state_i_0[0]  
        (.A(mbx_curr_state[3]), .B(mbx_curr_state[2]), .C(
        BKIF_MBXWR_DONE_i_1), .D(mbx_curr_state[0]), .Y(
        mbx_next_state_i_0[0]));
    CFG4 #( .INIT(16'hEFEC) )  \FSM_WITH_ONEHOT.mbx_next_state_i_0[2]  
        (.A(mbx_curr_state[3]), .B(BKIF_MBXWR_DONE_i_1), .C(
        mbx_curr_state[2]), .D(mbx_curr_state[1]), .Y(
        mbx_next_state_i_0[2]));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[31]  (.A(
        MAILBOX_RDATA_net_0[31]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[31]));
    SLE \MBX_WDATA[0]  (.D(cm_wdata_Z[0]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(MAILBOX_WDATA_0));
    SLE \MBX_WDATA[29]  (.D(cm_wdata_Z[29]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(MAILBOX_WDATA_29));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[15]  (.A(
        MAILBOX_RDATA_net_0[15]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[15]));
    CFG3 #( .INIT(8'h10) )  \FSM_WITH_ONEHOT.mbx_wrinprog14  (.A(
        mbx_curr_state[0]), .B(N_80_1), .C(mbx_curr_state[1]), .Y(
        mbx_wrinprog14));
    CFG3 #( .INIT(8'hF7) )  \FSM_WITH_ONEHOT.mbx_next_state_i_o2[2]  (
        .A(mbx_next_state30), .B(mbx_curr_state[0]), .C(mbxrd_done_NE), 
        .Y(N_120));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[3]  (.A(
        MAILBOX_RDATA_net_0[3]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[3]));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[8]  (.A(
        MAILBOX_RDATA_net_0[8]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[8]));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[29]  (.A(
        MAILBOX_RDATA_net_0[29]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[29]));
    SLE \MBX_ADDR[1]  (.D(cm_addr_Z[1]), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), 
        .EN(mbx_curr_state_2_i), .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(MAILBOX_ADDR[1]));
    CFG2 #( .INIT(4'h1) )  \mbx_rdhold_ready.m1  (.A(mbx_curr_state[0])
        , .B(mbx_curr_state[1]), .Y(N_141_i_2));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[26]  (.A(
        MAILBOX_RDATA_net_0[26]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[26]));
    SLE BKIF_MBXRDATA_NXTREQ_r (.D(ac_mbxrdata_upd), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(BKIF_MBXRDATA_NXTREQ_r_Z));
    SLE \MBX_ADDR[3]  (.D(cm_addr_Z[3]), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), 
        .EN(mbx_curr_state_2_i), .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(MAILBOX_ADDR[3]));
    CFG4 #( .INIT(16'h0008) )  \FSM_WITH_ONEHOT.mbx_wrinprog21  (.A(
        mbx_curr_state[3]), .B(mbx_curr_state[0]), .C(
        mbx_curr_state[2]), .D(mbx_curr_state[1]), .Y(mbx_wrinprog21));
    CFG4 #( .INIT(16'h04A0) )  \FSM_WITH_ONEHOT.mbx_curr_state_RNO[3]  
        (.A(BKIF_MBXWR_DONE_i_1), .B(N_120), .C(mbx_curr_state[2]), .D(
        mbx_curr_state[3]), .Y(N_112_i));
    CFG3 #( .INIT(8'hB8) )  \cm_addr[2]  (.A(calc_mbxrdaddr[2]), .B(
        mbx_curr_state[0]), .C(calc_mbxwraddr[2]), .Y(cm_addr_Z[2]));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[11]  (.A(
        MAILBOX_RDATA_net_0[11]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[11]));
    SLE \MBX_ADDR[4]  (.D(cm_addr_Z[4]), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), 
        .EN(mbx_curr_state_2_i), .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(MAILBOX_ADDR[4]));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[5]  (.A(
        MAILBOX_RDATA_net_0[5]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[5]));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[25]  (.A(
        MAILBOX_RDATA_net_0[25]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[25]));
    CFG4 #( .INIT(16'h0040) )  mbx_rdinprog_0_a3 (.A(mbx_curr_state[3])
        , .B(N_141_i_2), .C(BKIF_MBXRD_INIT_pedge), .D(
        BKIF_MBXWR_INIT_pedge), .Y(N_141_i));
    GND GND_Z (.Y(GND));
    VCC VCC_Z (.Y(VCC));
    CFG4 #( .INIT(16'h3331) )  
        \un1_FSM_WITH_ONEHOT.mbx_curr_state_2_0_RNIIQPSE  (.A(
        mbx_wrinprog14), .B(mbx_curr_state_2_0), .C(
        un1_BKIF_MBXWDATA_NXTREQ), .D(BKIF_MBXWRREQ_DONE), .Y(
        mbx_curr_state_2_i));
    CFG3 #( .INIT(8'h80) )  \cm_wdata[2]  (.A(ac_reg_mbxwdata_2), .B(
        ca_sysserv_inprog), .C(cm_wdata_1_sqmuxa_Z), .Y(cm_wdata_Z[2]));
    CFG4 #( .INIT(16'h0200) )  \BKIF_MBXWR_DONE_1_0_a2[0]  (.A(
        mbx_curr_state[3]), .B(mbx_curr_state[0]), .C(
        mbx_curr_state[2]), .D(mbx_curr_state[1]), .Y(BKIF_MBXRD_DONE));
    SLE \FSM_WITH_ONEHOT.mbx_curr_state[0]  (.D(N_106_i), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(mbx_curr_state[0]));
    CFG4 #( .INIT(16'h5476) )  \mbx_rdhold_ready.m6  (.A(
        mbx_curr_state[3]), .B(mbx_curr_state[2]), .C(N_141_i_2), .D(
        N_8_mux), .Y(mbx_rdhold_ready));
    CFG2 #( .INIT(4'h2) )  \BKIF_MBXWR_DONE_1_0_a2[2]  (.A(
        BKIF_MBXWR_DONE_i_1), .B(N_80_1), .Y(BKIF_MBXWR_DONE));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[17]  (.A(
        MAILBOX_RDATA_net_0[17]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[17]));
    CFG2 #( .INIT(4'h4) )  \FSM_WITH_ONEHOT.mbx_next_state30  (.A(
        ac_mbxrdata_upd), .B(BKIF_MBXRDATA_NXTREQ_r_Z), .Y(
        mbx_next_state30));
    SLE \FSM_WITH_ONEHOT.mbx_curr_state[3]  (.D(N_112_i), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(mbx_curr_state[3]));
    CFG4 #( .INIT(16'h000D) )  \FSM_WITH_ONEHOT.mbx_curr_state_RNO[0]  
        (.A(mbx_curr_state[0]), .B(N_116), .C(mbx_next_state_i_0[0]), 
        .D(N_123), .Y(N_106_i));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[30]  (.A(
        MAILBOX_RDATA_net_0[30]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[30]));
    CFG2 #( .INIT(4'h7) )  \FSM_WITH_ONEHOT.mbx_next_state_i_o2[1]  (
        .A(mbxrd_done_NE), .B(mbx_next_state30), .Y(N_116));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXECC[0]  (.A(MAILBOX_ECC_net_0[0]), 
        .B(mbx_wrinprog21), .Y(ca_reg_mbxecc[0]));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[6]  (.A(
        MAILBOX_RDATA_net_0[6]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[6]));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[21]  (.A(
        MAILBOX_RDATA_net_0[21]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[21]));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[0]  (.A(
        MAILBOX_RDATA_net_0[0]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[0]));
    CFG4 #( .INIT(16'hCFC5) )  \mbx_wrhold_ready.m4  (.A(
        BKIF_MBXWR_INIT_pedge), .B(N_7_mux), .C(mbx_curr_state[1]), .D(
        mbx_curr_state[0]), .Y(N_5));
    SLE \MBX_WDATA[2]  (.D(cm_wdata_Z[2]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(MAILBOX_WDATA_2));
    SLE \MBX_ADDR[6]  (.D(cm_addr_Z[6]), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), 
        .EN(mbx_curr_state_2_i), .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(MAILBOX_ADDR[6]));
    CFG3 #( .INIT(8'h80) )  \cm_wdata[0]  (.A(ac_reg_mbxwdata_0), .B(
        ca_sysserv_inprog), .C(cm_wdata_1_sqmuxa_Z), .Y(cm_wdata_Z[0]));
    CFG4 #( .INIT(16'hFEBF) )  
        \un1_FSM_WITH_ONEHOT.mbx_curr_state_2_0  (.A(mbx_curr_state[3])
        , .B(mbx_curr_state[0]), .C(mbx_curr_state[2]), .D(
        mbx_curr_state[1]), .Y(mbx_curr_state_2_0));
    SLE \MBX_ADDR[8]  (.D(cm_addr_Z[8]), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), 
        .EN(mbx_curr_state_2_i), .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(MAILBOX_ADDR[8]));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[14]  (.A(
        MAILBOX_RDATA_net_0[14]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[14]));
    SLE \FSM_WITH_ONEHOT.mbx_curr_state[2]  (.D(N_110_i), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(mbx_curr_state[2]));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[9]  (.A(
        MAILBOX_RDATA_net_0[9]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[9]));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[4]  (.A(
        MAILBOX_RDATA_net_0[4]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[4]));
    SLE \MBX_ADDR[7]  (.D(cm_addr_Z[7]), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), 
        .EN(mbx_curr_state_2_i), .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(
        GND), .LAT(GND), .Q(MAILBOX_ADDR[7]));
    CFG3 #( .INIT(8'hB8) )  \cm_addr[4]  (.A(calc_mbxrdaddr[4]), .B(
        mbx_curr_state[0]), .C(calc_mbxwraddr[4]), .Y(cm_addr_Z[4]));
    SLE BKIF_RDHOLD_READY (.D(mbx_rdhold_ready), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(GND), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(BKIF_RDHOLD_READY_Z));
    CFG3 #( .INIT(8'hB8) )  \cm_addr[3]  (.A(calc_mbxrdaddr[3]), .B(
        mbx_curr_state[0]), .C(calc_mbxwraddr[3]), .Y(cm_addr_Z[3]));
    CFG2 #( .INIT(4'h8) )  \BKIF_MBXRDATA[27]  (.A(
        MAILBOX_RDATA_net_0[27]), .B(mbx_wrinprog21), .Y(
        ca_reg_mbxrdata[27]));
    CFG3 #( .INIT(8'h01) )  \mbx_wrhold_ready.m3  (.A(
        BKIF_MBXWRREQ_DONE), .B(un1_BKIF_MBXWDATA_NXTREQ), .C(
        mbx_curr_state[0]), .Y(N_7_mux));
    CFG3 #( .INIT(8'h40) )  cm_wdata_1_sqmuxa (.A(BKIF_MBXWRREQ_DONE), 
        .B(un1_BKIF_MBXWDATA_NXTREQ), .C(mbx_wrinprog14), .Y(
        cm_wdata_1_sqmuxa_Z));
    CFG3 #( .INIT(8'hB8) )  \cm_addr[5]  (.A(calc_mbxrdaddr[5]), .B(
        mbx_curr_state[0]), .C(calc_mbxwraddr[5]), .Y(cm_addr_Z[5]));
    
endmodule


module CoreSysServices_PF_ReqArbiter_Z5(
       un10_command_i_0,
       ac_reg_cmd_0,
       sysserv_req_r3,
       ca_ss_busy_fallpulse,
       ac_sysserv_busy,
       ffnontimed_inprog,
       fftimed_inprog,
       PF_CLK_DIV_C0_0_CLK_OUT,
       dff,
       ca_sysserv_inprog
    );
output un10_command_i_0;
input  ac_reg_cmd_0;
input  sysserv_req_r3;
input  ca_ss_busy_fallpulse;
input  ac_sysserv_busy;
output ffnontimed_inprog;
output fftimed_inprog;
input  PF_CLK_DIV_C0_0_CLK_OUT;
input  dff;
output ca_sysserv_inprog;

    wire [2:0] arb_curr_state;
    wire [0:0] arb_next_state_cnst_i_0_0_Z;
    wire VCC, N_233_i, GND, fftimed_req_inprog, 
        ffnontimed_req_inprog_i_i_a4_Z, ARB_SYSSERV_BUSY_r_Z, N_234_i, 
        N_5_i, arb_next_state_1_sqmuxa_1_i_0_Z, arb_next_state26, 
        un1_ARB_SYSSERV_REQ, un1_arb_next_state_0_sqmuxa_i_0_Z;
    
    GND GND_Z (.Y(GND));
    SLE \FSM_WITH_ONEHOT.arb_curr_state[2]  (.D(N_234_i), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(arb_curr_state[2]));
    VCC VCC_Z (.Y(VCC));
    CFG4 #( .INIT(16'h005C) )  
        \FSM_WITH_ONEHOT.un1_ARB_SYSSERV_REQ_RNIH160J  (.A(
        arb_next_state26), .B(un1_ARB_SYSSERV_REQ), .C(
        arb_curr_state[0]), .D(arb_next_state_cnst_i_0_0_Z[0]), .Y(
        N_5_i));
    CFG3 #( .INIT(8'h0E) )  \sysserv_req_inprog.N_233_i  (.A(
        un1_ARB_SYSSERV_REQ), .B(arb_curr_state[0]), .C(
        arb_next_state_cnst_i_0_0_Z[0]), .Y(N_233_i));
    SLE \FSM_WITH_ONEHOT.arb_curr_state[1]  (.D(N_5_i), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(arb_next_state_1_sqmuxa_1_i_0_Z), 
        .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        arb_curr_state[1]));
    SLE ARB_FFNONTIMEDREQ_INPROG (.D(ffnontimed_req_inprog_i_i_a4_Z), 
        .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(ffnontimed_inprog));
    CFG2 #( .INIT(4'h8) )  ARB_SYSSERVREQ_INPROG_RNI9SL48 (.A(
        ca_sysserv_inprog), .B(ac_reg_cmd_0), .Y(un10_command_i_0));
    CFG3 #( .INIT(8'h10) )  ffnontimed_req_inprog_i_i_a4 (.A(
        arb_curr_state[2]), .B(arb_curr_state[1]), .C(
        arb_curr_state[0]), .Y(ffnontimed_req_inprog_i_i_a4_Z));
    CFG3 #( .INIT(8'hBE) )  \arb_next_state_cnst_i_0_0[0]  (.A(
        arb_curr_state[2]), .B(arb_curr_state[1]), .C(
        arb_curr_state[0]), .Y(arb_next_state_cnst_i_0_0_Z[0]));
    SLE \FSM_WITH_ONEHOT.arb_curr_state[0]  (.D(N_5_i), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(arb_next_state_1_sqmuxa_1_i_0_Z), 
        .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        arb_curr_state[0]));
    CFG4 #( .INIT(16'hFEFD) )  arb_next_state_1_sqmuxa_1_i_0 (.A(
        arb_curr_state[0]), .B(ca_ss_busy_fallpulse), .C(
        arb_curr_state[2]), .D(arb_curr_state[1]), .Y(
        arb_next_state_1_sqmuxa_1_i_0_Z));
    SLE ARB_SYSSERV_BUSY_r (.D(ac_sysserv_busy), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(ARB_SYSSERV_BUSY_r_Z));
    SLE ARB_FFTIMEDREQ_INPROG (.D(fftimed_req_inprog), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(fftimed_inprog));
    CFG4 #( .INIT(16'h0F07) )  \FSM_WITH_ONEHOT.arb_curr_state_RNO[2]  
        (.A(arb_curr_state[1]), .B(arb_curr_state[0]), .C(
        un1_arb_next_state_0_sqmuxa_i_0_Z), .D(arb_next_state26), .Y(
        N_234_i));
    CFG2 #( .INIT(4'h4) )  \FSM_WITH_ONEHOT.arb_next_state26  (.A(
        ac_sysserv_busy), .B(ARB_SYSSERV_BUSY_r_Z), .Y(
        arb_next_state26));
    CFG4 #( .INIT(16'h0002) )  \FSM_WITH_ONEHOT.un1_ARB_SYSSERV_REQ  (
        .A(sysserv_req_r3), .B(fftimed_inprog), .C(ffnontimed_inprog), 
        .D(ac_sysserv_busy), .Y(un1_ARB_SYSSERV_REQ));
    CFG3 #( .INIT(8'h04) )  fftimed_req_inprog_0_a2_0_a4 (.A(
        arb_curr_state[2]), .B(arb_curr_state[1]), .C(
        arb_curr_state[0]), .Y(fftimed_req_inprog));
    SLE ARB_SYSSERVREQ_INPROG (.D(N_233_i), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(ca_sysserv_inprog));
    CFG4 #( .INIT(16'hF1F7) )  un1_arb_next_state_0_sqmuxa_i_0 (.A(
        arb_curr_state[0]), .B(ca_ss_busy_fallpulse), .C(
        arb_curr_state[2]), .D(arb_curr_state[1]), .Y(
        un1_arb_next_state_0_sqmuxa_i_0_Z));
    
endmodule


module CoreSysServices_PF_Ctrl_Z8(
       ac_reg_mbxwdata_2,
       ac_reg_mbxwdata_0,
       ca_reg_mbxrdata,
       ca_reg_mbxecc,
       ca_reg_status,
       ac_reg_cmd_0,
       ac_reg_cmd_2,
       STATUS_net_0_0,
       STATUS_net_0_1,
       STATUS_net_0_2,
       STATUS_net_0_3,
       STATUS_net_0_4,
       STATUS_net_0_5,
       STATUS_net_0_10,
       STATUS_net_0_11,
       STATUS_net_0_12,
       STATUS_net_0_13,
       STATUS_net_0_14,
       STATUS_net_0_15,
       ac_calc_mbxwraddr_2,
       ac_calc_mbxwraddr_0,
       ac_reg_rcnt_2,
       ac_reg_rcnt_0,
       ac_reg_wcnt_2,
       ac_reg_wcnt_0,
       ac_calc_mbxrdaddr_0,
       ac_calc_mbxrdaddr_2,
       main_curr_state,
       ac_reg_req_0,
       ca_clrmbxrdata_upd,
       ac_mbxrdata_upd,
       ac_mbxwdata_upd,
       BKIF_HOLD_READY,
       ssi_next_state26,
       ca_status_wen,
       ac_sysserv_busy,
       ca_ss_busy_fallpulse,
       ca_mbx_ren,
       ac_status_rddone,
       ca_clrmbxwdata_upd,
       do_mbxwr_1z,
       ca_reg_busy,
       ca_main_reg_wen,
       hold_pready21,
       hold_pready23,
       ca_ff_inprog_1z,
       ca_sysserv_inprog,
       ca_ss_busy,
       sync_out_ack_1z,
       PF_CLK_DIV_C0_0_CLK_OUT,
       dff
    );
input  ac_reg_mbxwdata_2;
input  ac_reg_mbxwdata_0;
output [31:0] ca_reg_mbxrdata;
output [1:0] ca_reg_mbxecc;
output [9:6] ca_reg_status;
input  ac_reg_cmd_0;
input  ac_reg_cmd_2;
output STATUS_net_0_0;
output STATUS_net_0_1;
output STATUS_net_0_2;
output STATUS_net_0_3;
output STATUS_net_0_4;
output STATUS_net_0_5;
output STATUS_net_0_10;
output STATUS_net_0_11;
output STATUS_net_0_12;
output STATUS_net_0_13;
output STATUS_net_0_14;
output STATUS_net_0_15;
input  ac_calc_mbxwraddr_2;
input  ac_calc_mbxwraddr_0;
input  ac_reg_rcnt_2;
input  ac_reg_rcnt_0;
input  ac_reg_wcnt_2;
input  ac_reg_wcnt_0;
input  ac_calc_mbxrdaddr_0;
input  ac_calc_mbxrdaddr_2;
output [2:1] main_curr_state;
input  ac_reg_req_0;
output ca_clrmbxrdata_upd;
input  ac_mbxrdata_upd;
input  ac_mbxwdata_upd;
output BKIF_HOLD_READY;
output ssi_next_state26;
output ca_status_wen;
input  ac_sysserv_busy;
input  ca_ss_busy_fallpulse;
output ca_mbx_ren;
input  ac_status_rddone;
output ca_clrmbxwdata_upd;
output do_mbxwr_1z;
output ca_reg_busy;
output ca_main_reg_wen;
output hold_pready21;
output hold_pready23;
output ca_ff_inprog_1z;
output ca_sysserv_inprog;
output ca_ss_busy;
output sync_out_ack_1z;
input  PF_CLK_DIV_C0_0_CLK_OUT;
input  dff;

    wire [8:0] calc_mbxrdaddr_Z;
    wire [8:0] calc_mbxrdaddr_s;
    wire [9:0] mbxrd_cnt;
    wire [9:0] mbxrd_cnt_s;
    wire [8:0] calc_mbxwraddr_Z;
    wire [8:0] calc_mbxwraddr_s;
    wire [9:0] mbxwr_cnt;
    wire [9:0] mbxwr_cnt_s;
    wire [2:0] main_next_state;
    wire [0:0] main_curr_state_Z;
    wire [8:0] mbxwr_cnt_cry;
    wire [0:0] mbxwr_cnt_RNII17OF_Y;
    wire [1:1] mbxwr_cnt_RNI1OU0O_Y;
    wire [2:2] mbxwr_cnt_RNIHFM901_Y;
    wire [3:3] mbxwr_cnt_RNI28EI81_Y;
    wire [4:4] mbxwr_cnt_RNIK16RG1_Y;
    wire [5:5] mbxwr_cnt_RNI7ST3P1_Y;
    wire [6:6] mbxwr_cnt_RNIRNLC12_Y;
    wire [7:7] mbxwr_cnt_RNIGKDL92_Y;
    wire [9:9] mbxwr_cnt_RNO_FCO;
    wire [9:9] mbxwr_cnt_RNO_Y;
    wire [8:8] mbxwr_cnt_RNI6I5UH2_Y;
    wire [7:0] calc_mbxwraddr_cry;
    wire [0:0] calc_mbxwraddr_5_RNIHL7LO_Y;
    wire [2:0] calc_mbxwraddr_5_Z;
    wire [1:1] calc_mbxwraddr_RNIN01831_Y;
    wire [2:2] calc_mbxwraddr_5_RNI8EPDK1_Y;
    wire [3:3] calc_mbxwraddr_RNIGRI0V1_Y;
    wire [4:4] calc_mbxwraddr_RNIP9CJ92_Y;
    wire [5:5] calc_mbxwraddr_RNI3P56K2_Y;
    wire [6:6] calc_mbxwraddr_RNIE9VOU2_Y;
    wire [8:8] calc_mbxwraddr_RNO_FCO;
    wire [8:8] calc_mbxwraddr_RNO_Y;
    wire [7:7] calc_mbxwraddr_RNIQQOB93_Y;
    wire [8:0] mbxrd_cnt_cry;
    wire [0:0] mbxrd_cnt_RNICHVHO_Y;
    wire [1:1] mbxrd_cnt_RNI87HJU_Y;
    wire [2:2] mbxrd_cnt_RNI5U2L41_Y;
    wire [3:3] mbxrd_cnt_RNI3MKMA1_Y;
    wire [4:4] mbxrd_cnt_RNI2F6OG1_Y;
    wire [5:5] mbxrd_cnt_RNI29OPM1_Y;
    wire [6:6] mbxrd_cnt_RNI34ARS1_Y;
    wire [7:7] mbxrd_cnt_RNI50SS22_Y;
    wire [9:9] mbxrd_cnt_RNO_FCO;
    wire [9:9] mbxrd_cnt_RNO_Y;
    wire [8:8] mbxrd_cnt_RNI8TDU82_Y;
    wire [7:0] calc_mbxrdaddr_cry;
    wire [0:0] calc_mbxrdaddr_RNIN714U_Y;
    wire [1:1] calc_mbxrdaddr_RNI956F21_Y;
    wire [2:2] calc_mbxrdaddr_RNIJKP2E1_Y;
    wire [3:3] calc_mbxrdaddr_RNI7KUDI1_Y;
    wire [4:4] calc_mbxrdaddr_RNISK3PM1_Y;
    wire [5:5] calc_mbxrdaddr_RNIIM84R1_Y;
    wire [6:6] calc_mbxrdaddr_RNI9PDFV1_Y;
    wire [8:8] calc_mbxrdaddr_RNO_FCO;
    wire [8:8] calc_mbxrdaddr_RNO_Y;
    wire [7:7] calc_mbxrdaddr_RNI1TIQ32_Y;
    wire [2:0] un10_command_i;
    wire [1:1] ssi_curr_state;
    wire [0:0] ssi_next_state_m0;
    wire [0:0] main_next_state_2;
    wire [0:0] ssi_next_state_m2_2;
    wire [0:0] ssi_next_state_m2;
    wire [15:0] CMD;
    wire [8:0] MAILBOX_ADDR;
    wire [29:0] MAILBOX_WDATA;
    wire [9:6] STATUS_net_0;
    wire [31:0] MAILBOX_RDATA_net_0;
    wire [1:0] MAILBOX_ECC_net_0;
    wire VCC, calc_mbxrdaddre, GND, mbxrd_cnte, un1_calc_mbxwraddr16_i, 
        mbxwr_cnte, sync_int_ack_Z, ACK_net_0, sync_int_busy_Z, BUSY, 
        sysserv_req_r1_Z, sysserv_req_r3_Z, sysserv_req_r2_Z, 
        mbxwr_active_r_Z, hold_pready22, ucvalid_cmd_r_Z, 
        ucvalid_cmd_4, mbxrd_active_r_Z, mbxrd_active, 
        ff_mbxwdata_upd_Z, ca_clrmbxwdata_upd_i, un1_BKIF_MBX_WEN_Z, 
        mbxwr_cnt_cry_cy, mbxwr_active_r_RNI4CFF7_0_S, 
        mbxwr_active_r_RNI4CFF7_0_Y, BKIF_MBXWR_INIT_pedge, 
        calc_mbxwraddr_cry_cy, mbxwr_active_r_RNI4CFF7_S, 
        mbxwr_active_r_RNI4CFF7_Y, mbxrd_cnt_cry_cy, 
        mbxrd_active_r_RNIHSDGI_0_S, mbxrd_active_r_RNIHSDGI_0_Y, 
        BKIF_MBXRD_INIT_pedge, calc_mbxrdaddr_cry_cy, 
        mbxrd_active_r_RNIHSDGI_S, mbxrd_active_r_RNIHSDGI_Y, 
        ffnontimed_inprog, fftimed_inprog, calc_mbxwraddr7_Z, request, 
        un1_hold_pready26_1_i, N_322, un6_mbxwr_done_NE_6, 
        un6_mbxwr_done_NE_5, un6_mbxwr_done_NE_4, un25_mbxwr_done_6, 
        un25_mbxwr_done_5, mbxrd_done_NE_6, mbxrd_done_NE_5, 
        mbxrd_done_NE_4, ucvalid_cmd8_Z, un1_sysserv_inprog_1, 
        do_mbxrd_Z, ssi_trans_done, N_12, m9_0_1, BKIF_MBXWR_DONE, 
        m9_1_0, un25_mbxwr_done, un1_mbxwr_done_1, mbxrd_done_NE, 
        ssi_curr_state_2_1, BKIF_INIT_r, N_11, BKIF_MBXRD_DONE, N_18, 
        ssi_next_state27, SS_BUSY_SYNC_falledge, un1_ssi_next_state28, 
        cs_req_1_sqmuxa, un1_sysserv_inprog_1_0, BKIF_MBXWRREQ_DONE, 
        N_210, N_209, N_208, N_207, N_206, N_205, N_204, N_203, N_202, 
        N_201, N_200, N_199, N_198, N_197, N_196, N_195, N_194, N_193, 
        N_192, N_191, N_190, N_189, N_188, N_187, N_186, N_185, N_184, 
        N_183, N_182, N_181, N_180, N_179, N_178, N_177, N_176, N_175, 
        N_174, N_173, N_172, N_171, N_334, N_294, N_293, REQ, 
        US_RESTORE;
    
    ARI1 #( .INIT(20'h42200) )  \genblk2.mbxrd_cnt_RNI8TDU82[8]  (.A(
        VCC), .B(mbxrd_cnt[8]), .C(BKIF_MBXRD_INIT_pedge), .D(GND), 
        .FCI(mbxrd_cnt_cry[7]), .S(mbxrd_cnt_s[8]), .Y(
        mbxrd_cnt_RNI8TDU82_Y[8]), .FCO(mbxrd_cnt_cry[8]));
    SLE \genblk2.mbxrd_cnt[5]  (.D(mbxrd_cnt_s[5]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(mbxrd_cnte), .ALn(dff), .ADn(VCC)
        , .SLn(VCC), .SD(GND), .LAT(GND), .Q(mbxrd_cnt[5]));
    ARI1 #( .INIT(20'h42200) )  \calc_mbxrdaddr_RNI1TIQ32[7]  (.A(VCC), 
        .B(calc_mbxrdaddr_Z[7]), .C(BKIF_MBXRD_INIT_pedge), .D(GND), 
        .FCI(calc_mbxrdaddr_cry[6]), .S(calc_mbxrdaddr_s[7]), .Y(
        calc_mbxrdaddr_RNI1TIQ32_Y[7]), .FCO(calc_mbxrdaddr_cry[7]));
    SLE \calc_mbxwraddr[2]  (.D(calc_mbxwraddr_s[2]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(un1_calc_mbxwraddr16_i), .ALn(
        dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        calc_mbxwraddr_Z[2]));
    CFG4 #( .INIT(16'h2000) )  
        \FSM_WITH_ONEHOT.main_next_state_2_0_.m9_1_1  (.A(
        main_curr_state[1]), .B(main_curr_state_Z[0]), .C(
        ssi_trans_done), .D(do_mbxrd_Z), .Y(m9_0_1));
    CFG4 #( .INIT(16'hA0E4) )  \un10_command_u[0]  (.A(
        ca_sysserv_inprog), .B(ca_ff_inprog_1z), .C(ac_reg_cmd_0), .D(
        ffnontimed_inprog), .Y(un10_command_i[0]));
    CFG2 #( .INIT(4'h2) )  calc_mbxwraddr7 (.A(ca_ff_inprog_1z), .B(
        ca_sysserv_inprog), .Y(calc_mbxwraddr7_Z));
    SLE \genblk1.mbxwr_cnt[1]  (.D(mbxwr_cnt_s[1]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(mbxwr_cnte), .ALn(dff), .ADn(VCC)
        , .SLn(VCC), .SD(GND), .LAT(GND), .Q(mbxwr_cnt[1]));
    CFG2 #( .INIT(4'h8) )  un1_hold_pready26_1 (.A(main_curr_state[1]), 
        .B(main_curr_state[2]), .Y(un1_hold_pready26_1_i));
    CFG4 #( .INIT(16'h0001) )  \genblk1.un25_mbxwr_done_5  (.A(
        mbxwr_cnt[9]), .B(mbxwr_cnt[7]), .C(mbxwr_cnt[5]), .D(
        mbxwr_cnt[3]), .Y(un25_mbxwr_done_5));
    ARI1 #( .INIT(20'h4AC00) )  \calc_mbxrdaddr_RNIN714U[0]  (.A(VCC), 
        .B(ac_calc_mbxrdaddr_0), .C(calc_mbxrdaddr_Z[0]), .D(
        BKIF_MBXRD_INIT_pedge), .FCI(calc_mbxrdaddr_cry_cy), .S(
        calc_mbxrdaddr_s[0]), .Y(calc_mbxrdaddr_RNIN714U_Y[0]), .FCO(
        calc_mbxrdaddr_cry[0]));
    CFG4 #( .INIT(16'h555D) )  \FSM_WITH_ONEHOT.ssi_next_state_1[0]  (
        .A(ssi_curr_state_2_1), .B(hold_pready23), .C(BKIF_INIT_r), .D(
        ssi_curr_state[1]), .Y(ssi_next_state_m0[0]));
    CFG3 #( .INIT(8'hF8) )  \genblk1.un1_sysserv_inprog_1_RNIQEHHA  (
        .A(ca_clrmbxwdata_upd), .B(un1_sysserv_inprog_1_0), .C(
        BKIF_MBXWR_INIT_pedge), .Y(mbxwr_cnte));
    CFG4 #( .INIT(16'hFFFE) )  \genblk2.mbxrd_done_NE_5  (.A(
        mbxrd_cnt[9]), .B(mbxrd_cnt[6]), .C(mbxrd_cnt[5]), .D(
        mbxrd_cnt[1]), .Y(mbxrd_done_NE_5));
    CFG2 #( .INIT(4'h8) )  sel_mbxwdata_upd_0 (.A(ca_ff_inprog_1z), .B(
        ff_mbxwdata_upd_Z), .Y(N_322));
    SLE \genblk1.mbxwr_cnt[8]  (.D(mbxwr_cnt_s[8]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(mbxwr_cnte), .ALn(dff), .ADn(VCC)
        , .SLn(VCC), .SD(GND), .LAT(GND), .Q(mbxwr_cnt[8]));
    ARI1 #( .INIT(20'h42200) )  \genblk2.mbxrd_cnt_RNICHVHO[0]  (.A(
        VCC), .B(mbxrd_cnt[0]), .C(BKIF_MBXRD_INIT_pedge), .D(GND), 
        .FCI(mbxrd_cnt_cry_cy), .S(mbxrd_cnt_s[0]), .Y(
        mbxrd_cnt_RNICHVHO_Y[0]), .FCO(mbxrd_cnt_cry[0]));
    SLE ucvalid_cmd_r (.D(ucvalid_cmd_4), .CLK(PF_CLK_DIV_C0_0_CLK_OUT)
        , .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(
        GND), .Q(ucvalid_cmd_r_Z));
    SLE \calc_mbxwraddr[4]  (.D(calc_mbxwraddr_s[4]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(un1_calc_mbxwraddr16_i), .ALn(
        dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        calc_mbxwraddr_Z[4]));
    ARI1 #( .INIT(20'h42200) )  \calc_mbxwraddr_RNI3P56K2[5]  (.A(VCC), 
        .B(calc_mbxwraddr_Z[5]), .C(BKIF_MBXWR_INIT_pedge), .D(GND), 
        .FCI(calc_mbxwraddr_cry[4]), .S(calc_mbxwraddr_s[5]), .Y(
        calc_mbxwraddr_RNI3P56K2_Y[5]), .FCO(calc_mbxwraddr_cry[5]));
    ARI1 #( .INIT(20'h42200) )  \genblk2.mbxrd_cnt_RNI3MKMA1[3]  (.A(
        VCC), .B(mbxrd_cnt[3]), .C(BKIF_MBXRD_INIT_pedge), .D(GND), 
        .FCI(mbxrd_cnt_cry[2]), .S(mbxrd_cnt_s[3]), .Y(
        mbxrd_cnt_RNI3MKMA1_Y[3]), .FCO(mbxrd_cnt_cry[3]));
    CFG4 #( .INIT(16'hF3F2) )  
        \FSM_WITH_ONEHOT.main_next_state_2_0_.m9  (.A(m9_0_1), .B(
        main_curr_state[2]), .C(main_next_state_2[0]), .D(m9_1_0), .Y(
        main_next_state[0]));
    SLE \calc_mbxwraddr[0]  (.D(calc_mbxwraddr_s[0]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(un1_calc_mbxwraddr16_i), .ALn(
        dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        calc_mbxwraddr_Z[0]));
    SLE \genblk2.mbxrd_cnt[3]  (.D(mbxrd_cnt_s[3]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(mbxrd_cnte), .ALn(dff), .ADn(VCC)
        , .SLn(VCC), .SD(GND), .LAT(GND), .Q(mbxrd_cnt[3]));
    CFG4 #( .INIT(16'h08F8) )  \un29_mbxwr_done_u[0]  (.A(
        un25_mbxwr_done), .B(ca_ff_inprog_1z), .C(ca_sysserv_inprog), 
        .D(un1_mbxwr_done_1), .Y(BKIF_MBXWRREQ_DONE));
    SLE \calc_mbxwraddr[7]  (.D(calc_mbxwraddr_s[7]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(un1_calc_mbxwraddr16_i), .ALn(
        dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        calc_mbxwraddr_Z[7]));
    CFG4 #( .INIT(16'hFFFE) )  \genblk1.un6_mbxwr_done_NE_5  (.A(
        mbxwr_cnt[9]), .B(mbxwr_cnt[6]), .C(mbxwr_cnt[5]), .D(
        mbxwr_cnt[1]), .Y(un6_mbxwr_done_NE_5));
    SLE \genblk1.mbxwr_cnt[2]  (.D(mbxwr_cnt_s[2]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(mbxwr_cnte), .ALn(dff), .ADn(VCC)
        , .SLn(VCC), .SD(GND), .LAT(GND), .Q(mbxwr_cnt[2]));
    CFG4 #( .INIT(16'hF444) )  \genblk1.un1_sysserv_inprog_1  (.A(
        un25_mbxwr_done), .B(ca_ff_inprog_1z), .C(ca_sysserv_inprog), 
        .D(un1_mbxwr_done_1), .Y(un1_sysserv_inprog_1_0));
    SLE \FSM_WITH_ONEHOT.main_curr_state[1]  (.D(main_next_state[1]), 
        .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(main_curr_state[1]));
    SLE \genblk1.mbxwr_cnt[0]  (.D(mbxwr_cnt_s[0]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(mbxwr_cnte), .ALn(dff), .ADn(VCC)
        , .SLn(VCC), .SD(GND), .LAT(GND), .Q(mbxwr_cnt[0]));
    ARI1 #( .INIT(20'h42200) )  \calc_mbxrdaddr_RNO[8]  (.A(VCC), .B(
        calc_mbxrdaddr_Z[8]), .C(BKIF_MBXRD_INIT_pedge), .D(GND), .FCI(
        calc_mbxrdaddr_cry[7]), .S(calc_mbxrdaddr_s[8]), .Y(
        calc_mbxrdaddr_RNO_Y[8]), .FCO(calc_mbxrdaddr_RNO_FCO[8]));
    ARI1 #( .INIT(20'h42200) )  \genblk2.mbxrd_cnt_RNI5U2L41[2]  (.A(
        VCC), .B(mbxrd_cnt[2]), .C(BKIF_MBXRD_INIT_pedge), .D(GND), 
        .FCI(mbxrd_cnt_cry[1]), .S(mbxrd_cnt_s[2]), .Y(
        mbxrd_cnt_RNI5U2L41_Y[2]), .FCO(mbxrd_cnt_cry[2]));
    ARI1 #( .INIT(20'h42200) )  \genblk1.mbxwr_cnt_RNI6I5UH2[8]  (.A(
        VCC), .B(mbxwr_cnt[8]), .C(BKIF_MBXWR_INIT_pedge), .D(GND), 
        .FCI(mbxwr_cnt_cry[7]), .S(mbxwr_cnt_s[8]), .Y(
        mbxwr_cnt_RNI6I5UH2_Y[8]), .FCO(mbxwr_cnt_cry[8]));
    CFG4 #( .INIT(16'h050C) )  
        \FSM_WITH_ONEHOT.main_next_state_2_0_.m9_0_1  (.A(
        BKIF_MBXWR_DONE), .B(do_mbxwr_1z), .C(main_curr_state[1]), .D(
        main_curr_state_Z[0]), .Y(m9_1_0));
    CoreSysServices_PF_SSIIF_Z6 u_SSIIF (.ca_reg_status({
        ca_reg_status[9], ca_reg_status[8], ca_reg_status[7], 
        ca_reg_status[6]}), .ssi_curr_state_0(ssi_curr_state[1]), 
        .ssi_next_state_m2_0(ssi_next_state_m2[0]), .STATUS_net_0({
        STATUS_net_0[9], STATUS_net_0[8], STATUS_net_0[7], 
        STATUS_net_0[6]}), .CMD_0(CMD[0]), .CMD_2(CMD[2]), .CMD_6(
        CMD[6]), .CMD_15(CMD[15]), .un10_command_i_0(un10_command_i[0])
        , .un10_command_i_2(un10_command_i[2]), .ca_ss_busy(ca_ss_busy)
        , .request(request), .un1_ssi_next_state28_1z(
        un1_ssi_next_state28), .cs_req_1_sqmuxa_1z(cs_req_1_sqmuxa), 
        .ca_status_wen(ca_status_wen), .ffnontimed_inprog(
        ffnontimed_inprog), .ssi_next_state26(ssi_next_state26), 
        .ssi_trans_done(ssi_trans_done), .ssi_curr_state_2_1(
        ssi_curr_state_2_1), .sync_out_ack(sync_out_ack_1z), 
        .ssi_next_state27(ssi_next_state27), .calc_mbxwraddr7(
        calc_mbxwraddr7_Z), .REQ(REQ), .hold_pready23(hold_pready23), 
        .BKIF_INIT_r_1z(BKIF_INIT_r), .ca_ss_busy_fallpulse(
        ca_ss_busy_fallpulse), .PF_CLK_DIV_C0_0_CLK_OUT(
        PF_CLK_DIV_C0_0_CLK_OUT), .dff(dff), .SS_BUSY_SYNC_falledge_1z(
        SS_BUSY_SYNC_falledge));
    ARI1 #( .INIT(20'h42200) )  \calc_mbxwraddr_RNIQQOB93[7]  (.A(VCC), 
        .B(calc_mbxwraddr_Z[7]), .C(BKIF_MBXWR_INIT_pedge), .D(GND), 
        .FCI(calc_mbxwraddr_cry[6]), .S(calc_mbxwraddr_s[7]), .Y(
        calc_mbxwraddr_RNIQQOB93_Y[7]), .FCO(calc_mbxwraddr_cry[7]));
    CFG3 #( .INIT(8'h62) )  \mbxrd_active.m2  (.A(main_curr_state[2]), 
        .B(main_curr_state[1]), .C(main_curr_state_Z[0]), .Y(
        mbxrd_active));
    CFG2 #( .INIT(4'h8) )  sysserv_req_r3_RNI4B8F3 (.A(
        ca_sysserv_inprog), .B(sysserv_req_r3_Z), .Y(request));
    CFG2 #( .INIT(4'h2) )  calc_mbxrdaddr7 (.A(mbxrd_active), .B(
        mbxrd_active_r_Z), .Y(BKIF_MBXRD_INIT_pedge));
    SLE mbxwr_active_r (.D(hold_pready22), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(mbxwr_active_r_Z));
    CFG4 #( .INIT(16'hE0F0) )  un1_BKIF_MBX_WEN_RNILRG8D (.A(
        ca_ff_inprog_1z), .B(ca_sysserv_inprog), .C(un1_BKIF_MBX_WEN_Z)
        , .D(BKIF_MBXWR_INIT_pedge), .Y(un1_calc_mbxwraddr16_i));
    ARI1 #( .INIT(20'h4DD00) )  mbxwr_active_r_RNI4CFF7 (.A(VCC), .B(
        hold_pready22), .C(mbxwr_active_r_Z), .D(GND), .FCI(VCC), .S(
        mbxwr_active_r_RNI4CFF7_S), .Y(mbxwr_active_r_RNI4CFF7_Y), 
        .FCO(calc_mbxwraddr_cry_cy));
    ARI1 #( .INIT(20'h4DD00) )  mbxrd_active_r_RNIHSDGI (.A(VCC), .B(
        mbxrd_active), .C(mbxrd_active_r_Z), .D(GND), .FCI(VCC), .S(
        mbxrd_active_r_RNIHSDGI_S), .Y(mbxrd_active_r_RNIHSDGI_Y), 
        .FCO(calc_mbxrdaddr_cry_cy));
    SLE \calc_mbxrdaddr[4]  (.D(calc_mbxrdaddr_s[4]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(calc_mbxrdaddre), .ALn(dff), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        calc_mbxrdaddr_Z[4]));
    ARI1 #( .INIT(20'h42200) )  \genblk1.mbxwr_cnt_RNO[9]  (.A(VCC), 
        .B(mbxwr_cnt[9]), .C(BKIF_MBXWR_INIT_pedge), .D(GND), .FCI(
        mbxwr_cnt_cry[8]), .S(mbxwr_cnt_s[9]), .Y(mbxwr_cnt_RNO_Y[9]), 
        .FCO(mbxwr_cnt_RNO_FCO[9]));
    SLE \genblk1.mbxwr_cnt[7]  (.D(mbxwr_cnt_s[7]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(mbxwr_cnte), .ALn(dff), .ADn(VCC)
        , .SLn(VCC), .SD(GND), .LAT(GND), .Q(mbxwr_cnt[7]));
    CFG4 #( .INIT(16'hFFFE) )  \genblk2.mbxrd_done_NE_6  (.A(
        mbxrd_cnt[8]), .B(mbxrd_cnt[7]), .C(mbxrd_cnt[4]), .D(
        mbxrd_cnt[3]), .Y(mbxrd_done_NE_6));
    SLE \calc_mbxrdaddr[7]  (.D(calc_mbxrdaddr_s[7]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(calc_mbxrdaddre), .ALn(dff), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        calc_mbxrdaddr_Z[7]));
    SLE \genblk1.mbxwr_cnt[5]  (.D(mbxwr_cnt_s[5]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(mbxwr_cnte), .ALn(dff), .ADn(VCC)
        , .SLn(VCC), .SD(GND), .LAT(GND), .Q(mbxwr_cnt[5]));
    ARI1 #( .INIT(20'h42200) )  \calc_mbxrdaddr_RNISK3PM1[4]  (.A(VCC), 
        .B(calc_mbxrdaddr_Z[4]), .C(BKIF_MBXRD_INIT_pedge), .D(GND), 
        .FCI(calc_mbxrdaddr_cry[3]), .S(calc_mbxrdaddr_s[4]), .Y(
        calc_mbxrdaddr_RNISK3PM1_Y[4]), .FCO(calc_mbxrdaddr_cry[4]));
    CFG3 #( .INIT(8'h04) )  ca_main_reg_wen_0_a2 (.A(
        main_curr_state_Z[0]), .B(un1_sysserv_inprog_1), .C(
        main_curr_state[2]), .Y(ca_main_reg_wen));
    CoreSysServices_PF_MBXIF_Z7 u_MBXIF (.ca_reg_mbxecc({
        ca_reg_mbxecc[1], ca_reg_mbxecc[0]}), .MAILBOX_ECC_net_0({
        MAILBOX_ECC_net_0[1], MAILBOX_ECC_net_0[0]}), .ca_reg_mbxrdata({
        ca_reg_mbxrdata[31], ca_reg_mbxrdata[30], ca_reg_mbxrdata[29], 
        ca_reg_mbxrdata[28], ca_reg_mbxrdata[27], ca_reg_mbxrdata[26], 
        ca_reg_mbxrdata[25], ca_reg_mbxrdata[24], ca_reg_mbxrdata[23], 
        ca_reg_mbxrdata[22], ca_reg_mbxrdata[21], ca_reg_mbxrdata[20], 
        ca_reg_mbxrdata[19], ca_reg_mbxrdata[18], ca_reg_mbxrdata[17], 
        ca_reg_mbxrdata[16], ca_reg_mbxrdata[15], ca_reg_mbxrdata[14], 
        ca_reg_mbxrdata[13], ca_reg_mbxrdata[12], ca_reg_mbxrdata[11], 
        ca_reg_mbxrdata[10], ca_reg_mbxrdata[9], ca_reg_mbxrdata[8], 
        ca_reg_mbxrdata[7], ca_reg_mbxrdata[6], ca_reg_mbxrdata[5], 
        ca_reg_mbxrdata[4], ca_reg_mbxrdata[3], ca_reg_mbxrdata[2], 
        ca_reg_mbxrdata[1], ca_reg_mbxrdata[0]}), .MAILBOX_RDATA_net_0({
        MAILBOX_RDATA_net_0[31], MAILBOX_RDATA_net_0[30], 
        MAILBOX_RDATA_net_0[29], MAILBOX_RDATA_net_0[28], 
        MAILBOX_RDATA_net_0[27], MAILBOX_RDATA_net_0[26], 
        MAILBOX_RDATA_net_0[25], MAILBOX_RDATA_net_0[24], 
        MAILBOX_RDATA_net_0[23], MAILBOX_RDATA_net_0[22], 
        MAILBOX_RDATA_net_0[21], MAILBOX_RDATA_net_0[20], 
        MAILBOX_RDATA_net_0[19], MAILBOX_RDATA_net_0[18], 
        MAILBOX_RDATA_net_0[17], MAILBOX_RDATA_net_0[16], 
        MAILBOX_RDATA_net_0[15], MAILBOX_RDATA_net_0[14], 
        MAILBOX_RDATA_net_0[13], MAILBOX_RDATA_net_0[12], 
        MAILBOX_RDATA_net_0[11], MAILBOX_RDATA_net_0[10], 
        MAILBOX_RDATA_net_0[9], MAILBOX_RDATA_net_0[8], 
        MAILBOX_RDATA_net_0[7], MAILBOX_RDATA_net_0[6], 
        MAILBOX_RDATA_net_0[5], MAILBOX_RDATA_net_0[4], 
        MAILBOX_RDATA_net_0[3], MAILBOX_RDATA_net_0[2], 
        MAILBOX_RDATA_net_0[1], MAILBOX_RDATA_net_0[0]}), 
        .ac_reg_mbxwdata_2(ac_reg_mbxwdata_2), .ac_reg_mbxwdata_0(
        ac_reg_mbxwdata_0), .calc_mbxwraddr({calc_mbxwraddr_Z[8], 
        calc_mbxwraddr_Z[7], calc_mbxwraddr_Z[6], calc_mbxwraddr_Z[5], 
        calc_mbxwraddr_Z[4], calc_mbxwraddr_Z[3], calc_mbxwraddr_Z[2], 
        calc_mbxwraddr_Z[1], calc_mbxwraddr_Z[0]}), .calc_mbxrdaddr({
        calc_mbxrdaddr_Z[8], calc_mbxrdaddr_Z[7], calc_mbxrdaddr_Z[6], 
        calc_mbxrdaddr_Z[5], calc_mbxrdaddr_Z[4], calc_mbxrdaddr_Z[3], 
        calc_mbxrdaddr_Z[2], calc_mbxrdaddr_Z[1], calc_mbxrdaddr_Z[0]})
        , .MAILBOX_WDATA_0(MAILBOX_WDATA[0]), .MAILBOX_WDATA_29(
        MAILBOX_WDATA[29]), .MAILBOX_WDATA_2(MAILBOX_WDATA[2]), 
        .MAILBOX_ADDR({MAILBOX_ADDR[8], MAILBOX_ADDR[7], 
        MAILBOX_ADDR[6], MAILBOX_ADDR[5], MAILBOX_ADDR[4], 
        MAILBOX_ADDR[3], MAILBOX_ADDR[2], MAILBOX_ADDR[1], 
        MAILBOX_ADDR[0]}), .BKIF_HOLD_READY(BKIF_HOLD_READY), 
        .calc_mbxrdaddre(calc_mbxrdaddre), .N_322(N_322), 
        .ac_mbxwdata_upd(ac_mbxwdata_upd), .BKIF_MBXRD_INIT_pedge(
        BKIF_MBXRD_INIT_pedge), .BKIF_MBXWR_DONE(BKIF_MBXWR_DONE), 
        .calc_mbxwraddr7(calc_mbxwraddr7_Z), .ca_sysserv_inprog(
        ca_sysserv_inprog), .BKIF_MBXWRREQ_DONE(BKIF_MBXWRREQ_DONE), 
        .BKIF_MBXRD_DONE(BKIF_MBXRD_DONE), .mbxrd_done_NE(
        mbxrd_done_NE), .BKIF_MBXWR_INIT_pedge(BKIF_MBXWR_INIT_pedge), 
        .ac_mbxrdata_upd(ac_mbxrdata_upd), .ca_mbx_ren(ca_mbx_ren), 
        .ca_clrmbxrdata_upd(ca_clrmbxrdata_upd), 
        .PF_CLK_DIV_C0_0_CLK_OUT(PF_CLK_DIV_C0_0_CLK_OUT), .dff(dff), 
        .ca_clrmbxwdata_upd_i(ca_clrmbxwdata_upd_i), 
        .ca_clrmbxwdata_upd(ca_clrmbxwdata_upd));
    ARI1 #( .INIT(20'h42200) )  \calc_mbxrdaddr_RNI7KUDI1[3]  (.A(VCC), 
        .B(calc_mbxrdaddr_Z[3]), .C(BKIF_MBXRD_INIT_pedge), .D(GND), 
        .FCI(calc_mbxrdaddr_cry[2]), .S(calc_mbxrdaddr_s[3]), .Y(
        calc_mbxrdaddr_RNI7KUDI1_Y[3]), .FCO(calc_mbxrdaddr_cry[3]));
    SLE mbxrd_active_r (.D(mbxrd_active), .CLK(PF_CLK_DIV_C0_0_CLK_OUT)
        , .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(
        GND), .Q(mbxrd_active_r_Z));
    SLE \genblk2.mbxrd_cnt[6]  (.D(mbxrd_cnt_s[6]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(mbxrd_cnte), .ALn(dff), .ADn(VCC)
        , .SLn(VCC), .SD(GND), .LAT(GND), .Q(mbxrd_cnt[6]));
    SLE sync_int_busy (.D(BUSY), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(
        VCC), .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        sync_int_busy_Z));
    SLE sync_out_busy (.D(sync_int_busy_Z), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(ca_ss_busy));
    CFG3 #( .INIT(8'h10) )  \FSM_WITH_ONEHOT.hold_pready22  (.A(
        main_curr_state[2]), .B(main_curr_state[1]), .C(
        main_curr_state_Z[0]), .Y(hold_pready22));
    CFG3 #( .INIT(8'h80) )  do_mbxwr (.A(calc_mbxwraddr7_Z), .B(
        ucvalid_cmd_4), .C(un10_command_i[0]), .Y(do_mbxwr_1z));
    CFG4 #( .INIT(16'hCAC0) )  
        \FSM_WITH_ONEHOT.main_next_state_2_0_.m18  (.A(
        main_curr_state_Z[0]), .B(N_18), .C(main_curr_state[2]), .D(
        main_curr_state[1]), .Y(main_next_state[2]));
    SLE \calc_mbxrdaddr[3]  (.D(calc_mbxrdaddr_s[3]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(calc_mbxrdaddre), .ALn(dff), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        calc_mbxrdaddr_Z[3]));
    ARI1 #( .INIT(20'h42200) )  \calc_mbxwraddr_RNIP9CJ92[4]  (.A(VCC), 
        .B(calc_mbxwraddr_Z[4]), .C(BKIF_MBXWR_INIT_pedge), .D(GND), 
        .FCI(calc_mbxwraddr_cry[3]), .S(calc_mbxwraddr_s[4]), .Y(
        calc_mbxwraddr_RNIP9CJ92_Y[4]), .FCO(calc_mbxwraddr_cry[4]));
    ARI1 #( .INIT(20'h42200) )  \calc_mbxrdaddr_RNI9PDFV1[6]  (.A(VCC), 
        .B(calc_mbxrdaddr_Z[6]), .C(BKIF_MBXRD_INIT_pedge), .D(GND), 
        .FCI(calc_mbxrdaddr_cry[5]), .S(calc_mbxrdaddr_s[6]), .Y(
        calc_mbxrdaddr_RNI9PDFV1_Y[6]), .FCO(calc_mbxrdaddr_cry[6]));
    ARI1 #( .INIT(20'h4DD00) )  mbxrd_active_r_RNIHSDGI_0 (.A(VCC), .B(
        mbxrd_active), .C(mbxrd_active_r_Z), .D(GND), .FCI(VCC), .S(
        mbxrd_active_r_RNIHSDGI_0_S), .Y(mbxrd_active_r_RNIHSDGI_0_Y), 
        .FCO(mbxrd_cnt_cry_cy));
    GND GND_Z (.Y(GND));
    CFG4 #( .INIT(16'h7BDE) )  \genblk2.mbxrd_done_NE_4  (.A(
        ac_reg_rcnt_2), .B(ac_reg_rcnt_0), .C(mbxrd_cnt[2]), .D(
        mbxrd_cnt[0]), .Y(mbxrd_done_NE_4));
    ARI1 #( .INIT(20'h42200) )  \genblk1.mbxwr_cnt_RNIK16RG1[4]  (.A(
        VCC), .B(mbxwr_cnt[4]), .C(BKIF_MBXWR_INIT_pedge), .D(GND), 
        .FCI(mbxwr_cnt_cry[3]), .S(mbxwr_cnt_s[4]), .Y(
        mbxwr_cnt_RNIK16RG1_Y[4]), .FCO(mbxwr_cnt_cry[4]));
    ARI1 #( .INIT(20'h42200) )  \genblk1.mbxwr_cnt_RNIGKDL92[7]  (.A(
        VCC), .B(mbxwr_cnt[7]), .C(BKIF_MBXWR_INIT_pedge), .D(GND), 
        .FCI(mbxwr_cnt_cry[6]), .S(mbxwr_cnt_s[7]), .Y(
        mbxwr_cnt_RNIGKDL92_Y[7]), .FCO(mbxwr_cnt_cry[7]));
    ARI1 #( .INIT(20'h42200) )  \genblk2.mbxrd_cnt_RNI29OPM1[5]  (.A(
        VCC), .B(mbxrd_cnt[5]), .C(BKIF_MBXRD_INIT_pedge), .D(GND), 
        .FCI(mbxrd_cnt_cry[4]), .S(mbxrd_cnt_s[5]), .Y(
        mbxrd_cnt_RNI29OPM1_Y[5]), .FCO(mbxrd_cnt_cry[5]));
    SLE sync_int_ack (.D(ACK_net_0), .CLK(PF_CLK_DIV_C0_0_CLK_OUT), 
        .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), 
        .Q(sync_int_ack_Z));
    SLE \calc_mbxrdaddr[8]  (.D(calc_mbxrdaddr_s[8]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(calc_mbxrdaddre), .ALn(dff), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        calc_mbxrdaddr_Z[8]));
    VCC VCC_Z (.Y(VCC));
    SLE \genblk2.mbxrd_cnt[4]  (.D(mbxrd_cnt_s[4]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(mbxrd_cnte), .ALn(dff), .ADn(VCC)
        , .SLn(VCC), .SD(GND), .LAT(GND), .Q(mbxrd_cnt[4]));
    ARI1 #( .INIT(20'h4DD00) )  mbxwr_active_r_RNI4CFF7_0 (.A(VCC), .B(
        hold_pready22), .C(mbxwr_active_r_Z), .D(GND), .FCI(VCC), .S(
        mbxwr_active_r_RNI4CFF7_0_S), .Y(mbxwr_active_r_RNI4CFF7_0_Y), 
        .FCO(mbxwr_cnt_cry_cy));
    CFG4 #( .INIT(16'hF808) )  \FSM_WITH_ONEHOT.ssi_next_state_2[0]  (
        .A(ssi_next_state27), .B(SS_BUSY_SYNC_falledge), .C(
        un1_ssi_next_state28), .D(cs_req_1_sqmuxa), .Y(
        ssi_next_state_m2_2[0]));
    ARI1 #( .INIT(20'h42200) )  \genblk1.mbxwr_cnt_RNII17OF[0]  (.A(
        VCC), .B(mbxwr_cnt[0]), .C(BKIF_MBXWR_INIT_pedge), .D(GND), 
        .FCI(mbxwr_cnt_cry_cy), .S(mbxwr_cnt_s[0]), .Y(
        mbxwr_cnt_RNII17OF_Y[0]), .FCO(mbxwr_cnt_cry[0]));
    ARI1 #( .INIT(20'h42200) )  \genblk2.mbxrd_cnt_RNI87HJU[1]  (.A(
        VCC), .B(mbxrd_cnt[1]), .C(BKIF_MBXRD_INIT_pedge), .D(GND), 
        .FCI(mbxrd_cnt_cry[0]), .S(mbxrd_cnt_s[1]), .Y(
        mbxrd_cnt_RNI87HJU_Y[1]), .FCO(mbxrd_cnt_cry[1]));
    CFG2 #( .INIT(4'h2) )  calc_mbxwraddr14 (.A(hold_pready22), .B(
        mbxwr_active_r_Z), .Y(BKIF_MBXWR_INIT_pedge));
    ARI1 #( .INIT(20'h42200) )  \genblk1.mbxwr_cnt_RNIHFM901[2]  (.A(
        VCC), .B(mbxwr_cnt[2]), .C(BKIF_MBXWR_INIT_pedge), .D(GND), 
        .FCI(mbxwr_cnt_cry[1]), .S(mbxwr_cnt_s[2]), .Y(
        mbxwr_cnt_RNIHFM901_Y[2]), .FCO(mbxwr_cnt_cry[2]));
    ARI1 #( .INIT(20'h42200) )  \genblk1.mbxwr_cnt_RNI7ST3P1[5]  (.A(
        VCC), .B(mbxwr_cnt[5]), .C(BKIF_MBXWR_INIT_pedge), .D(GND), 
        .FCI(mbxwr_cnt_cry[4]), .S(mbxwr_cnt_s[5]), .Y(
        mbxwr_cnt_RNI7ST3P1_Y[5]), .FCO(mbxwr_cnt_cry[5]));
    SLE \genblk2.mbxrd_cnt[1]  (.D(mbxrd_cnt_s[1]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(mbxrd_cnte), .ALn(dff), .ADn(VCC)
        , .SLn(VCC), .SD(GND), .LAT(GND), .Q(mbxrd_cnt[1]));
    CFG4 #( .INIT(16'h4051) )  
        \FSM_WITH_ONEHOT.main_next_state_2_0_.m13  (.A(
        main_curr_state[2]), .B(main_curr_state[1]), .C(N_12), .D(N_11)
        , .Y(main_next_state[1]));
    CFG4 #( .INIT(16'hE4A0) )  ucvalid_cmd_4_u (.A(request), .B(
        ucvalid_cmd_r_Z), .C(ucvalid_cmd8_Z), .D(ca_reg_busy), .Y(
        ucvalid_cmd_4));
    ARI1 #( .INIT(20'h42200) )  \genblk2.mbxrd_cnt_RNI34ARS1[6]  (.A(
        VCC), .B(mbxrd_cnt[6]), .C(BKIF_MBXRD_INIT_pedge), .D(GND), 
        .FCI(mbxrd_cnt_cry[5]), .S(mbxrd_cnt_s[6]), .Y(
        mbxrd_cnt_RNI34ARS1_Y[6]), .FCO(mbxrd_cnt_cry[6]));
    SLE sysserv_req_r2 (.D(sysserv_req_r1_Z), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(sysserv_req_r2_Z));
    SLE \calc_mbxrdaddr[1]  (.D(calc_mbxrdaddr_s[1]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(calc_mbxrdaddre), .ALn(dff), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        calc_mbxrdaddr_Z[1]));
    ARI1 #( .INIT(20'h4CA00) )  \calc_mbxwraddr_5_RNI8EPDK1[2]  (.A(
        VCC), .B(calc_mbxwraddr_Z[2]), .C(calc_mbxwraddr_5_Z[2]), .D(
        BKIF_MBXWR_INIT_pedge), .FCI(calc_mbxwraddr_cry[1]), .S(
        calc_mbxwraddr_s[2]), .Y(calc_mbxwraddr_5_RNI8EPDK1_Y[2]), 
        .FCO(calc_mbxwraddr_cry[2]));
    SLE \genblk2.mbxrd_cnt[7]  (.D(mbxrd_cnt_s[7]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(mbxrd_cnte), .ALn(dff), .ADn(VCC)
        , .SLn(VCC), .SD(GND), .LAT(GND), .Q(mbxrd_cnt[7]));
    CFG3 #( .INIT(8'hF2) )  \genblk2.mbxrd_done_NE_RNIF6TM9  (.A(
        ca_mbx_ren), .B(mbxrd_done_NE), .C(BKIF_MBXRD_INIT_pedge), .Y(
        mbxrd_cnte));
    ARI1 #( .INIT(20'h42200) )  \calc_mbxwraddr_RNIE9VOU2[6]  (.A(VCC), 
        .B(calc_mbxwraddr_Z[6]), .C(BKIF_MBXWR_INIT_pedge), .D(GND), 
        .FCI(calc_mbxwraddr_cry[5]), .S(calc_mbxwraddr_s[6]), .Y(
        calc_mbxwraddr_RNIE9VOU2_Y[6]), .FCO(calc_mbxwraddr_cry[6]));
    CFG4 #( .INIT(16'h0020) )  
        \FSM_WITH_ONEHOT.main_next_state_2_0_.m9_2_0  (.A(
        main_curr_state_Z[0]), .B(ac_status_rddone), .C(
        main_curr_state[2]), .D(main_curr_state[1]), .Y(
        main_next_state_2[0]));
    SLE \FSM_WITH_ONEHOT.main_curr_state[0]  (.D(main_next_state[0]), 
        .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(main_curr_state_Z[0]));
    CFG3 #( .INIT(8'h23) )  \FSM_WITH_ONEHOT.main_next_state_2_0_.m11  
        (.A(do_mbxrd_Z), .B(main_curr_state_Z[0]), .C(ssi_trans_done), 
        .Y(N_12));
    SLE \genblk1.mbxwr_cnt[4]  (.D(mbxwr_cnt_s[4]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(mbxwr_cnte), .ALn(dff), .ADn(VCC)
        , .SLn(VCC), .SD(GND), .LAT(GND), .Q(mbxwr_cnt[4]));
    ARI1 #( .INIT(20'h42200) )  \genblk1.mbxwr_cnt_RNI28EI81[3]  (.A(
        VCC), .B(mbxwr_cnt[3]), .C(BKIF_MBXWR_INIT_pedge), .D(GND), 
        .FCI(mbxwr_cnt_cry[2]), .S(mbxwr_cnt_s[3]), .Y(
        mbxwr_cnt_RNI28EI81_Y[3]), .FCO(mbxwr_cnt_cry[3]));
    CFG4 #( .INIT(16'h7477) )  
        \FSM_WITH_ONEHOT.main_next_state_2_0_.m10  (.A(BKIF_MBXWR_DONE)
        , .B(main_curr_state_Z[0]), .C(do_mbxwr_1z), .D(
        un1_sysserv_inprog_1), .Y(N_11));
    SLE \FSM_WITH_ONEHOT.main_curr_state[2]  (.D(main_next_state[2]), 
        .CLK(PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), 
        .SLn(VCC), .SD(GND), .LAT(GND), .Q(main_curr_state[2]));
    ARI1 #( .INIT(20'h4AC00) )  \calc_mbxrdaddr_RNIJKP2E1[2]  (.A(VCC), 
        .B(ac_calc_mbxrdaddr_2), .C(calc_mbxrdaddr_Z[2]), .D(
        BKIF_MBXRD_INIT_pedge), .FCI(calc_mbxrdaddr_cry[1]), .S(
        calc_mbxrdaddr_s[2]), .Y(calc_mbxrdaddr_RNIJKP2E1_Y[2]), .FCO(
        calc_mbxrdaddr_cry[2]));
    ARI1 #( .INIT(20'h42200) )  \calc_mbxwraddr_RNIN01831[1]  (.A(VCC), 
        .B(calc_mbxwraddr_Z[1]), .C(BKIF_MBXWR_INIT_pedge), .D(GND), 
        .FCI(calc_mbxwraddr_cry[0]), .S(calc_mbxwraddr_s[1]), .Y(
        calc_mbxwraddr_RNIN01831_Y[1]), .FCO(calc_mbxwraddr_cry[1]));
    CFG3 #( .INIT(8'h0D) )  un1_hold_pready26_1_RNIDBO8D (.A(
        hold_pready21), .B(ac_reg_req_0), .C(un1_hold_pready26_1_i), 
        .Y(ca_reg_busy));
    SLE sysserv_req_r3 (.D(sysserv_req_r2_Z), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(
        VCC), .SD(GND), .LAT(GND), .Q(sysserv_req_r3_Z));
    CFG3 #( .INIT(8'hC8) )  \FSM_WITH_ONEHOT.un1_sysserv_inprog_1  (.A(
        ca_ff_inprog_1z), .B(ucvalid_cmd_4), .C(ca_sysserv_inprog), .Y(
        un1_sysserv_inprog_1));
    SLE \genblk1.mbxwr_cnt[3]  (.D(mbxwr_cnt_s[3]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(mbxwr_cnte), .ALn(dff), .ADn(VCC)
        , .SLn(VCC), .SD(GND), .LAT(GND), .Q(mbxwr_cnt[3]));
    SLE \genblk1.mbxwr_cnt[6]  (.D(mbxwr_cnt_s[6]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(mbxwr_cnte), .ALn(dff), .ADn(VCC)
        , .SLn(VCC), .SD(GND), .LAT(GND), .Q(mbxwr_cnt[6]));
    ARI1 #( .INIT(20'h42200) )  \calc_mbxwraddr_RNIGRI0V1[3]  (.A(VCC), 
        .B(calc_mbxwraddr_Z[3]), .C(BKIF_MBXWR_INIT_pedge), .D(GND), 
        .FCI(calc_mbxwraddr_cry[2]), .S(calc_mbxwraddr_s[3]), .Y(
        calc_mbxwraddr_RNIGRI0V1_Y[3]), .FCO(calc_mbxwraddr_cry[3]));
    SYS_SERVICES #( .DIE_RTPF500ZT(1'h0) )  SYS_SERVICES_0 (.ACK(
        ACK_net_0), .BUSY(BUSY), .STATUS({STATUS_net_0_15, 
        STATUS_net_0_14, STATUS_net_0_13, STATUS_net_0_12, 
        STATUS_net_0_11, STATUS_net_0_10, STATUS_net_0[9], 
        STATUS_net_0[8], STATUS_net_0[7], STATUS_net_0[6], 
        STATUS_net_0_5, STATUS_net_0_4, STATUS_net_0_3, STATUS_net_0_2, 
        STATUS_net_0_1, STATUS_net_0_0}), .MAILBOX_RDATA({
        MAILBOX_RDATA_net_0[31], MAILBOX_RDATA_net_0[30], 
        MAILBOX_RDATA_net_0[29], MAILBOX_RDATA_net_0[28], 
        MAILBOX_RDATA_net_0[27], MAILBOX_RDATA_net_0[26], 
        MAILBOX_RDATA_net_0[25], MAILBOX_RDATA_net_0[24], 
        MAILBOX_RDATA_net_0[23], MAILBOX_RDATA_net_0[22], 
        MAILBOX_RDATA_net_0[21], MAILBOX_RDATA_net_0[20], 
        MAILBOX_RDATA_net_0[19], MAILBOX_RDATA_net_0[18], 
        MAILBOX_RDATA_net_0[17], MAILBOX_RDATA_net_0[16], 
        MAILBOX_RDATA_net_0[15], MAILBOX_RDATA_net_0[14], 
        MAILBOX_RDATA_net_0[13], MAILBOX_RDATA_net_0[12], 
        MAILBOX_RDATA_net_0[11], MAILBOX_RDATA_net_0[10], 
        MAILBOX_RDATA_net_0[9], MAILBOX_RDATA_net_0[8], 
        MAILBOX_RDATA_net_0[7], MAILBOX_RDATA_net_0[6], 
        MAILBOX_RDATA_net_0[5], MAILBOX_RDATA_net_0[4], 
        MAILBOX_RDATA_net_0[3], MAILBOX_RDATA_net_0[2], 
        MAILBOX_RDATA_net_0[1], MAILBOX_RDATA_net_0[0]}), .MAILBOX_ECC({
        MAILBOX_ECC_net_0[1], MAILBOX_ECC_net_0[0]}), .US_RESTORE(
        US_RESTORE), .CMD({CMD[15], GND, GND, GND, GND, GND, GND, GND, 
        GND, CMD[6], GND, GND, GND, CMD[2], GND, CMD[0]}), .REQ(REQ), 
        .ABORT(GND), .MAILBOX_CLK(PF_CLK_DIV_C0_0_CLK_OUT), 
        .MAILBOX_WRITE(ca_clrmbxwdata_upd), .MAILBOX_READ(ca_mbx_ren), 
        .MAILBOX_ADDR({MAILBOX_ADDR[8], MAILBOX_ADDR[7], 
        MAILBOX_ADDR[6], MAILBOX_ADDR[5], MAILBOX_ADDR[4], 
        MAILBOX_ADDR[3], MAILBOX_ADDR[2], MAILBOX_ADDR[1], 
        MAILBOX_ADDR[0]}), .MAILBOX_WDATA({GND, GND, MAILBOX_WDATA[29], 
        GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, 
        GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, GND, 
        GND, GND, MAILBOX_WDATA[2], GND, MAILBOX_WDATA[0]}));
    CFG3 #( .INIT(8'h04) )  \FSM_WITH_ONEHOT.hold_pready23  (.A(
        main_curr_state[2]), .B(main_curr_state[1]), .C(
        main_curr_state_Z[0]), .Y(hold_pready23));
    SLE \calc_mbxwraddr[5]  (.D(calc_mbxwraddr_s[5]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(un1_calc_mbxwraddr16_i), .ALn(
        dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        calc_mbxwraddr_Z[5]));
    ARI1 #( .INIT(20'h4CA00) )  \calc_mbxwraddr_5_RNIHL7LO[0]  (.A(VCC)
        , .B(calc_mbxwraddr_Z[0]), .C(calc_mbxwraddr_5_Z[0]), .D(
        BKIF_MBXWR_INIT_pedge), .FCI(calc_mbxwraddr_cry_cy), .S(
        calc_mbxwraddr_s[0]), .Y(calc_mbxwraddr_5_RNIHL7LO_Y[0]), .FCO(
        calc_mbxwraddr_cry[0]));
    SLE \calc_mbxrdaddr[2]  (.D(calc_mbxrdaddr_s[2]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(calc_mbxrdaddre), .ALn(dff), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        calc_mbxrdaddr_Z[2]));
    CFG4 #( .INIT(16'hFF04) )  \FSM_WITH_ONEHOT.ssi_next_state[0]  (.A(
        ssi_next_state27), .B(ssi_next_state_m0[0]), .C(
        un1_ssi_next_state28), .D(ssi_next_state_m2_2[0]), .Y(
        ssi_next_state_m2[0]));
    ARI1 #( .INIT(20'h42200) )  \genblk2.mbxrd_cnt_RNI2F6OG1[4]  (.A(
        VCC), .B(mbxrd_cnt[4]), .C(BKIF_MBXRD_INIT_pedge), .D(GND), 
        .FCI(mbxrd_cnt_cry[3]), .S(mbxrd_cnt_s[4]), .Y(
        mbxrd_cnt_RNI2F6OG1_Y[4]), .FCO(mbxrd_cnt_cry[4]));
    ARI1 #( .INIT(20'h42200) )  \calc_mbxrdaddr_RNIIM84R1[5]  (.A(VCC), 
        .B(calc_mbxrdaddr_Z[5]), .C(BKIF_MBXRD_INIT_pedge), .D(GND), 
        .FCI(calc_mbxrdaddr_cry[4]), .S(calc_mbxrdaddr_s[5]), .Y(
        calc_mbxrdaddr_RNIIM84R1_Y[5]), .FCO(calc_mbxrdaddr_cry[5]));
    CFG3 #( .INIT(8'h80) )  \calc_mbxwraddr_5[0]  (.A(
        ac_calc_mbxwraddr_0), .B(ca_sysserv_inprog), .C(
        BKIF_MBXWR_INIT_pedge), .Y(calc_mbxwraddr_5_Z[0]));
    ARI1 #( .INIT(20'h42200) )  \calc_mbxrdaddr_RNI956F21[1]  (.A(VCC), 
        .B(calc_mbxrdaddr_Z[1]), .C(BKIF_MBXRD_INIT_pedge), .D(GND), 
        .FCI(calc_mbxrdaddr_cry[0]), .S(calc_mbxrdaddr_s[1]), .Y(
        calc_mbxrdaddr_RNI956F21_Y[1]), .FCO(calc_mbxrdaddr_cry[1]));
    SLE \genblk2.mbxrd_cnt[9]  (.D(mbxrd_cnt_s[9]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(mbxrd_cnte), .ALn(dff), .ADn(VCC)
        , .SLn(VCC), .SD(GND), .LAT(GND), .Q(mbxrd_cnt[9]));
    CFG3 #( .INIT(8'h01) )  \genblk2.mbxrd_done_NE  (.A(
        mbxrd_done_NE_6), .B(mbxrd_done_NE_5), .C(mbxrd_done_NE_4), .Y(
        mbxrd_done_NE));
    CFG2 #( .INIT(4'h2) )  do_mbxrd (.A(ucvalid_cmd_4), .B(
        calc_mbxwraddr7_Z), .Y(do_mbxrd_Z));
    CFG4 #( .INIT(16'h0100) )  \genblk1.un25_mbxwr_done_6  (.A(
        mbxwr_cnt[8]), .B(mbxwr_cnt[4]), .C(mbxwr_cnt[2]), .D(
        mbxwr_cnt[0]), .Y(un25_mbxwr_done_6));
    ARI1 #( .INIT(20'h42200) )  \genblk2.mbxrd_cnt_RNO[9]  (.A(VCC), 
        .B(mbxrd_cnt[9]), .C(BKIF_MBXRD_INIT_pedge), .D(GND), .FCI(
        mbxrd_cnt_cry[8]), .S(mbxrd_cnt_s[9]), .Y(mbxrd_cnt_RNO_Y[9]), 
        .FCO(mbxrd_cnt_RNO_FCO[9]));
    CFG4 #( .INIT(16'h0305) )  
        \FSM_WITH_ONEHOT.main_next_state_2_0_.m17  (.A(BKIF_MBXRD_DONE)
        , .B(ac_status_rddone), .C(main_curr_state[1]), .D(
        main_curr_state_Z[0]), .Y(N_18));
    SLE \calc_mbxwraddr[3]  (.D(calc_mbxwraddr_s[3]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(un1_calc_mbxwraddr16_i), .ALn(
        dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        calc_mbxwraddr_Z[3]));
    CFG4 #( .INIT(16'h7BDE) )  \genblk1.un6_mbxwr_done_NE_4  (.A(
        ac_reg_wcnt_2), .B(ac_reg_wcnt_0), .C(mbxwr_cnt[2]), .D(
        mbxwr_cnt[0]), .Y(un6_mbxwr_done_NE_4));
    ARI1 #( .INIT(20'h45C00) )  \calc_mbxwraddr_RNO[8]  (.A(VCC), .B(
        ca_sysserv_inprog), .C(calc_mbxwraddr_Z[8]), .D(
        BKIF_MBXWR_INIT_pedge), .FCI(calc_mbxwraddr_cry[7]), .S(
        calc_mbxwraddr_s[8]), .Y(calc_mbxwraddr_RNO_Y[8]), .FCO(
        calc_mbxwraddr_RNO_FCO[8]));
    SLE \calc_mbxwraddr[1]  (.D(calc_mbxwraddr_s[1]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(un1_calc_mbxwraddr16_i), .ALn(
        dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        calc_mbxwraddr_Z[1]));
    CoreSysServices_PF_ReqArbiter_Z5 u_ReqArbiter (.un10_command_i_0(
        un10_command_i[2]), .ac_reg_cmd_0(ac_reg_cmd_2), 
        .sysserv_req_r3(sysserv_req_r3_Z), .ca_ss_busy_fallpulse(
        ca_ss_busy_fallpulse), .ac_sysserv_busy(ac_sysserv_busy), 
        .ffnontimed_inprog(ffnontimed_inprog), .fftimed_inprog(
        fftimed_inprog), .PF_CLK_DIV_C0_0_CLK_OUT(
        PF_CLK_DIV_C0_0_CLK_OUT), .dff(dff), .ca_sysserv_inprog(
        ca_sysserv_inprog));
    SLE \genblk2.mbxrd_cnt[0]  (.D(mbxrd_cnt_s[0]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(mbxrd_cnte), .ALn(dff), .ADn(VCC)
        , .SLn(VCC), .SD(GND), .LAT(GND), .Q(mbxrd_cnt[0]));
    ARI1 #( .INIT(20'h42200) )  \genblk1.mbxwr_cnt_RNIRNLC12[6]  (.A(
        VCC), .B(mbxwr_cnt[6]), .C(BKIF_MBXWR_INIT_pedge), .D(GND), 
        .FCI(mbxwr_cnt_cry[5]), .S(mbxwr_cnt_s[6]), .Y(
        mbxwr_cnt_RNIRNLC12_Y[6]), .FCO(mbxwr_cnt_cry[6]));
    SLE sync_out_ack (.D(sync_int_ack_Z), .CLK(PF_CLK_DIV_C0_0_CLK_OUT)
        , .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(
        GND), .Q(sync_out_ack_1z));
    CFG3 #( .INIT(8'h80) )  \calc_mbxwraddr_5[2]  (.A(
        ac_calc_mbxwraddr_2), .B(ca_sysserv_inprog), .C(
        BKIF_MBXWR_INIT_pedge), .Y(calc_mbxwraddr_5_Z[2]));
    SLE \genblk1.mbxwr_cnt[9]  (.D(mbxwr_cnt_s[9]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(mbxwr_cnte), .ALn(dff), .ADn(VCC)
        , .SLn(VCC), .SD(GND), .LAT(GND), .Q(mbxwr_cnt[9]));
    SLE \calc_mbxrdaddr[5]  (.D(calc_mbxrdaddr_s[5]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(calc_mbxrdaddre), .ALn(dff), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        calc_mbxrdaddr_Z[5]));
    SLE ff_mbxwdata_upd (.D(ca_clrmbxwdata_upd_i), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(un1_BKIF_MBX_WEN_Z), .ALn(dff), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        ff_mbxwdata_upd_Z));
    CFG2 #( .INIT(4'hE) )  un1_BKIF_MBX_WEN (.A(BKIF_MBXWR_INIT_pedge), 
        .B(ca_clrmbxwdata_upd), .Y(un1_BKIF_MBX_WEN_Z));
    SLE \genblk2.mbxrd_cnt[2]  (.D(mbxrd_cnt_s[2]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(mbxrd_cnte), .ALn(dff), .ADn(VCC)
        , .SLn(VCC), .SD(GND), .LAT(GND), .Q(mbxrd_cnt[2]));
    SLE \genblk2.mbxrd_cnt[8]  (.D(mbxrd_cnt_s[8]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(mbxrd_cnte), .ALn(dff), .ADn(VCC)
        , .SLn(VCC), .SD(GND), .LAT(GND), .Q(mbxrd_cnt[8]));
    SLE \calc_mbxwraddr[8]  (.D(calc_mbxwraddr_s[8]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(un1_calc_mbxwraddr16_i), .ALn(
        dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        calc_mbxwraddr_Z[8]));
    CFG3 #( .INIT(8'h01) )  ucvalid_cmd8 (.A(un10_command_i[0]), .B(
        calc_mbxwraddr7_Z), .C(un10_command_i[2]), .Y(ucvalid_cmd8_Z));
    CFG4 #( .INIT(16'hFFFE) )  \genblk1.un6_mbxwr_done_NE_6  (.A(
        mbxwr_cnt[8]), .B(mbxwr_cnt[7]), .C(mbxwr_cnt[4]), .D(
        mbxwr_cnt[3]), .Y(un6_mbxwr_done_NE_6));
    CFG3 #( .INIT(8'h01) )  \FSM_WITH_ONEHOT.hold_pready21  (.A(
        main_curr_state[2]), .B(main_curr_state[1]), .C(
        main_curr_state_Z[0]), .Y(hold_pready21));
    ARI1 #( .INIT(20'h42200) )  \genblk2.mbxrd_cnt_RNI50SS22[7]  (.A(
        VCC), .B(mbxrd_cnt[7]), .C(BKIF_MBXRD_INIT_pedge), .D(GND), 
        .FCI(mbxrd_cnt_cry[6]), .S(mbxrd_cnt_s[7]), .Y(
        mbxrd_cnt_RNI50SS22_Y[7]), .FCO(mbxrd_cnt_cry[7]));
    SLE \calc_mbxwraddr[6]  (.D(calc_mbxwraddr_s[6]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(un1_calc_mbxwraddr16_i), .ALn(
        dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        calc_mbxwraddr_Z[6]));
    SLE \calc_mbxrdaddr[0]  (.D(calc_mbxrdaddr_s[0]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(calc_mbxrdaddre), .ALn(dff), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        calc_mbxrdaddr_Z[0]));
    SLE sysserv_req_r1 (.D(ac_reg_req_0), .CLK(PF_CLK_DIV_C0_0_CLK_OUT)
        , .EN(VCC), .ALn(dff), .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(
        GND), .Q(sysserv_req_r1_Z));
    CFG2 #( .INIT(4'hE) )  ca_ff_inprog (.A(ffnontimed_inprog), .B(
        fftimed_inprog), .Y(ca_ff_inprog_1z));
    SLE \calc_mbxrdaddr[6]  (.D(calc_mbxrdaddr_s[6]), .CLK(
        PF_CLK_DIV_C0_0_CLK_OUT), .EN(calc_mbxrdaddre), .ALn(dff), 
        .ADn(VCC), .SLn(VCC), .SD(GND), .LAT(GND), .Q(
        calc_mbxrdaddr_Z[6]));
    CFG3 #( .INIT(8'hFE) )  \genblk1.un6_mbxwr_done_NE  (.A(
        un6_mbxwr_done_NE_6), .B(un6_mbxwr_done_NE_5), .C(
        un6_mbxwr_done_NE_4), .Y(un1_mbxwr_done_1));
    ARI1 #( .INIT(20'h42200) )  \genblk1.mbxwr_cnt_RNI1OU0O[1]  (.A(
        VCC), .B(mbxwr_cnt[1]), .C(BKIF_MBXWR_INIT_pedge), .D(GND), 
        .FCI(mbxwr_cnt_cry[0]), .S(mbxwr_cnt_s[1]), .Y(
        mbxwr_cnt_RNI1OU0O_Y[1]), .FCO(mbxwr_cnt_cry[1]));
    CFG4 #( .INIT(16'h1000) )  \genblk1.un25_mbxwr_done  (.A(
        mbxwr_cnt[6]), .B(mbxwr_cnt[1]), .C(un25_mbxwr_done_6), .D(
        un25_mbxwr_done_5), .Y(un25_mbxwr_done));
    
endmodule


module 
        PF_SYSTEM_SERVICES_C0_PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_Z9(
        
       dsn_reader_0_APBMaster_PWDATA_0,
       dsn_reader_0_APBMaster_PWDATA_2,
       reg_rdata_r,
       reg_rdata_12,
       dsn_reader_0_APBMaster_PADDR,
       dff,
       PF_CLK_DIV_C0_0_CLK_OUT,
       apb_rden,
       dsn_reader_0_APBMaster_PENABLE,
       dsn_reader_0_APBMaster_PSELx,
       dsn_reader_0_APBMaster_PWRITE,
       PREADY_1
    );
input  dsn_reader_0_APBMaster_PWDATA_0;
input  dsn_reader_0_APBMaster_PWDATA_2;
output [31:0] reg_rdata_r;
output [31:0] reg_rdata_12;
input  [5:2] dsn_reader_0_APBMaster_PADDR;
input  dff;
input  PF_CLK_DIV_C0_0_CLK_OUT;
output apb_rden;
input  dsn_reader_0_APBMaster_PENABLE;
input  dsn_reader_0_APBMaster_PSELx;
input  dsn_reader_0_APBMaster_PWRITE;
output PREADY_1;

    wire [2:1] main_curr_state;
    wire [0:0] ac_reg_req;
    wire [2:0] ac_reg_wcnt;
    wire [2:0] ac_reg_rcnt;
    wire [9:6] ca_reg_status;
    wire [15:0] STATUS_net_0;
    wire [31:0] ca_reg_mbxrdata;
    wire [1:0] ca_reg_mbxecc;
    wire [2:0] ac_reg_mbxwdata;
    wire [2:0] ac_calc_mbxwraddr;
    wire [2:0] ac_calc_mbxrdaddr;
    wire [2:0] ac_reg_cmd;
    wire ac_status_rddone, ca_main_reg_wen, hold_pready23, 
        BKIF_HOLD_READY, do_mbxwr, hold_pready21, sync_out_ack, 
        ssi_next_state26, ca_clrmbxwdata_upd, ac_sysserv_busy, 
        ca_ff_inprog, ca_sysserv_inprog, ca_ss_busy_fallpulse, 
        ca_status_wen, ac_mbxrdata_upd, ac_mbxwdata_upd, ca_mbx_ren, 
        ca_clrmbxrdata_upd, ca_reg_busy, ca_ss_busy, GND, VCC;
    
    CoreSysServices_PF_APBS_Z4 u_CoreSysServices_PF_APBS (
        .main_curr_state({main_curr_state[2], main_curr_state[1]}), 
        .dsn_reader_0_APBMaster_PADDR({dsn_reader_0_APBMaster_PADDR[5], 
        dsn_reader_0_APBMaster_PADDR[4], 
        dsn_reader_0_APBMaster_PADDR[3], 
        dsn_reader_0_APBMaster_PADDR[2]}), .ac_reg_req_0(ac_reg_req[0])
        , .ac_reg_wcnt_2(ac_reg_wcnt[2]), .ac_reg_wcnt_0(
        ac_reg_wcnt[0]), .ac_reg_rcnt_2(ac_reg_rcnt[2]), 
        .ac_reg_rcnt_0(ac_reg_rcnt[0]), .reg_rdata_12({
        reg_rdata_12[31], reg_rdata_12[30], reg_rdata_12[29], 
        reg_rdata_12[28], reg_rdata_12[27], reg_rdata_12[26], 
        reg_rdata_12[25], reg_rdata_12[24], reg_rdata_12[23], 
        reg_rdata_12[22], reg_rdata_12[21], reg_rdata_12[20], 
        reg_rdata_12[19], reg_rdata_12[18], reg_rdata_12[17], 
        reg_rdata_12[16], reg_rdata_12[15], reg_rdata_12[14], 
        reg_rdata_12[13], reg_rdata_12[12], reg_rdata_12[11], 
        reg_rdata_12[10], reg_rdata_12[9], reg_rdata_12[8], 
        reg_rdata_12[7], reg_rdata_12[6], reg_rdata_12[5], 
        reg_rdata_12[4], reg_rdata_12[3], reg_rdata_12[2], 
        reg_rdata_12[1], reg_rdata_12[0]}), .reg_rdata_r({
        reg_rdata_r[31], reg_rdata_r[30], reg_rdata_r[29], 
        reg_rdata_r[28], reg_rdata_r[27], reg_rdata_r[26], 
        reg_rdata_r[25], reg_rdata_r[24], reg_rdata_r[23], 
        reg_rdata_r[22], reg_rdata_r[21], reg_rdata_r[20], 
        reg_rdata_r[19], reg_rdata_r[18], reg_rdata_r[17], 
        reg_rdata_r[16], reg_rdata_r[15], reg_rdata_r[14], 
        reg_rdata_r[13], reg_rdata_r[12], reg_rdata_r[11], 
        reg_rdata_r[10], reg_rdata_r[9], reg_rdata_r[8], 
        reg_rdata_r[7], reg_rdata_r[6], reg_rdata_r[5], reg_rdata_r[4], 
        reg_rdata_r[3], reg_rdata_r[2], reg_rdata_r[1], reg_rdata_r[0]})
        , .ca_reg_status({ca_reg_status[9], ca_reg_status[8], 
        ca_reg_status[7], ca_reg_status[6]}), .STATUS_net_0_5(
        STATUS_net_0[5]), .STATUS_net_0_4(STATUS_net_0[4]), 
        .STATUS_net_0_3(STATUS_net_0[3]), .STATUS_net_0_2(
        STATUS_net_0[2]), .STATUS_net_0_1(STATUS_net_0[1]), 
        .STATUS_net_0_0(STATUS_net_0[0]), .STATUS_net_0_15(
        STATUS_net_0[15]), .STATUS_net_0_14(STATUS_net_0[14]), 
        .STATUS_net_0_13(STATUS_net_0[13]), .STATUS_net_0_12(
        STATUS_net_0[12]), .STATUS_net_0_11(STATUS_net_0[11]), 
        .STATUS_net_0_10(STATUS_net_0[10]), .ca_reg_mbxrdata({
        ca_reg_mbxrdata[31], ca_reg_mbxrdata[30], ca_reg_mbxrdata[29], 
        ca_reg_mbxrdata[28], ca_reg_mbxrdata[27], ca_reg_mbxrdata[26], 
        ca_reg_mbxrdata[25], ca_reg_mbxrdata[24], ca_reg_mbxrdata[23], 
        ca_reg_mbxrdata[22], ca_reg_mbxrdata[21], ca_reg_mbxrdata[20], 
        ca_reg_mbxrdata[19], ca_reg_mbxrdata[18], ca_reg_mbxrdata[17], 
        ca_reg_mbxrdata[16], ca_reg_mbxrdata[15], ca_reg_mbxrdata[14], 
        ca_reg_mbxrdata[13], ca_reg_mbxrdata[12], ca_reg_mbxrdata[11], 
        ca_reg_mbxrdata[10], ca_reg_mbxrdata[9], ca_reg_mbxrdata[8], 
        ca_reg_mbxrdata[7], ca_reg_mbxrdata[6], ca_reg_mbxrdata[5], 
        ca_reg_mbxrdata[4], ca_reg_mbxrdata[3], ca_reg_mbxrdata[2], 
        ca_reg_mbxrdata[1], ca_reg_mbxrdata[0]}), .ca_reg_mbxecc({
        ca_reg_mbxecc[1], ca_reg_mbxecc[0]}), .ac_reg_mbxwdata_0(
        ac_reg_mbxwdata[0]), .ac_reg_mbxwdata_2(ac_reg_mbxwdata[2]), 
        .ac_calc_mbxwraddr_0(ac_calc_mbxwraddr[0]), 
        .ac_calc_mbxwraddr_2(ac_calc_mbxwraddr[2]), 
        .dsn_reader_0_APBMaster_PWDATA_0(
        dsn_reader_0_APBMaster_PWDATA_0), 
        .dsn_reader_0_APBMaster_PWDATA_2(
        dsn_reader_0_APBMaster_PWDATA_2), .ac_calc_mbxrdaddr_0(
        ac_calc_mbxrdaddr[0]), .ac_calc_mbxrdaddr_2(
        ac_calc_mbxrdaddr[2]), .ac_reg_cmd_2(ac_reg_cmd[2]), 
        .ac_reg_cmd_0(ac_reg_cmd[0]), .ac_status_rddone_1z(
        ac_status_rddone), .ca_main_reg_wen(ca_main_reg_wen), 
        .hold_pready23(hold_pready23), .PREADY_1_1z(PREADY_1), 
        .BKIF_HOLD_READY(BKIF_HOLD_READY), .do_mbxwr(do_mbxwr), 
        .hold_pready21(hold_pready21), .dsn_reader_0_APBMaster_PWRITE(
        dsn_reader_0_APBMaster_PWRITE), .dsn_reader_0_APBMaster_PSELx(
        dsn_reader_0_APBMaster_PSELx), .dsn_reader_0_APBMaster_PENABLE(
        dsn_reader_0_APBMaster_PENABLE), .sync_out_ack(sync_out_ack), 
        .ssi_next_state26(ssi_next_state26), .ca_clrmbxwdata_upd(
        ca_clrmbxwdata_upd), .ac_sysserv_busy_1z(ac_sysserv_busy), 
        .ca_ff_inprog(ca_ff_inprog), .ca_sysserv_inprog(
        ca_sysserv_inprog), .ca_ss_busy_fallpulse_1z(
        ca_ss_busy_fallpulse), .apb_rden_1z(apb_rden), .ca_status_wen(
        ca_status_wen), .ac_mbxrdata_upd_1z(ac_mbxrdata_upd), 
        .ac_mbxwdata_upd_1z(ac_mbxwdata_upd), .ca_mbx_ren(ca_mbx_ren), 
        .ca_clrmbxrdata_upd(ca_clrmbxrdata_upd), .ca_reg_busy(
        ca_reg_busy), .ca_ss_busy(ca_ss_busy), 
        .PF_CLK_DIV_C0_0_CLK_OUT(PF_CLK_DIV_C0_0_CLK_OUT), .dff(dff));
    VCC VCC_Z (.Y(VCC));
    CoreSysServices_PF_Ctrl_Z8 u_CoreSysServices_PF_Ctrl (
        .ac_reg_mbxwdata_2(ac_reg_mbxwdata[2]), .ac_reg_mbxwdata_0(
        ac_reg_mbxwdata[0]), .ca_reg_mbxrdata({ca_reg_mbxrdata[31], 
        ca_reg_mbxrdata[30], ca_reg_mbxrdata[29], ca_reg_mbxrdata[28], 
        ca_reg_mbxrdata[27], ca_reg_mbxrdata[26], ca_reg_mbxrdata[25], 
        ca_reg_mbxrdata[24], ca_reg_mbxrdata[23], ca_reg_mbxrdata[22], 
        ca_reg_mbxrdata[21], ca_reg_mbxrdata[20], ca_reg_mbxrdata[19], 
        ca_reg_mbxrdata[18], ca_reg_mbxrdata[17], ca_reg_mbxrdata[16], 
        ca_reg_mbxrdata[15], ca_reg_mbxrdata[14], ca_reg_mbxrdata[13], 
        ca_reg_mbxrdata[12], ca_reg_mbxrdata[11], ca_reg_mbxrdata[10], 
        ca_reg_mbxrdata[9], ca_reg_mbxrdata[8], ca_reg_mbxrdata[7], 
        ca_reg_mbxrdata[6], ca_reg_mbxrdata[5], ca_reg_mbxrdata[4], 
        ca_reg_mbxrdata[3], ca_reg_mbxrdata[2], ca_reg_mbxrdata[1], 
        ca_reg_mbxrdata[0]}), .ca_reg_mbxecc({ca_reg_mbxecc[1], 
        ca_reg_mbxecc[0]}), .ca_reg_status({ca_reg_status[9], 
        ca_reg_status[8], ca_reg_status[7], ca_reg_status[6]}), 
        .ac_reg_cmd_0(ac_reg_cmd[0]), .ac_reg_cmd_2(ac_reg_cmd[2]), 
        .STATUS_net_0_0(STATUS_net_0[0]), .STATUS_net_0_1(
        STATUS_net_0[1]), .STATUS_net_0_2(STATUS_net_0[2]), 
        .STATUS_net_0_3(STATUS_net_0[3]), .STATUS_net_0_4(
        STATUS_net_0[4]), .STATUS_net_0_5(STATUS_net_0[5]), 
        .STATUS_net_0_10(STATUS_net_0[10]), .STATUS_net_0_11(
        STATUS_net_0[11]), .STATUS_net_0_12(STATUS_net_0[12]), 
        .STATUS_net_0_13(STATUS_net_0[13]), .STATUS_net_0_14(
        STATUS_net_0[14]), .STATUS_net_0_15(STATUS_net_0[15]), 
        .ac_calc_mbxwraddr_2(ac_calc_mbxwraddr[2]), 
        .ac_calc_mbxwraddr_0(ac_calc_mbxwraddr[0]), .ac_reg_rcnt_2(
        ac_reg_rcnt[2]), .ac_reg_rcnt_0(ac_reg_rcnt[0]), 
        .ac_reg_wcnt_2(ac_reg_wcnt[2]), .ac_reg_wcnt_0(ac_reg_wcnt[0]), 
        .ac_calc_mbxrdaddr_0(ac_calc_mbxrdaddr[0]), 
        .ac_calc_mbxrdaddr_2(ac_calc_mbxrdaddr[2]), .main_curr_state({
        main_curr_state[2], main_curr_state[1]}), .ac_reg_req_0(
        ac_reg_req[0]), .ca_clrmbxrdata_upd(ca_clrmbxrdata_upd), 
        .ac_mbxrdata_upd(ac_mbxrdata_upd), .ac_mbxwdata_upd(
        ac_mbxwdata_upd), .BKIF_HOLD_READY(BKIF_HOLD_READY), 
        .ssi_next_state26(ssi_next_state26), .ca_status_wen(
        ca_status_wen), .ac_sysserv_busy(ac_sysserv_busy), 
        .ca_ss_busy_fallpulse(ca_ss_busy_fallpulse), .ca_mbx_ren(
        ca_mbx_ren), .ac_status_rddone(ac_status_rddone), 
        .ca_clrmbxwdata_upd(ca_clrmbxwdata_upd), .do_mbxwr_1z(do_mbxwr)
        , .ca_reg_busy(ca_reg_busy), .ca_main_reg_wen(ca_main_reg_wen), 
        .hold_pready21(hold_pready21), .hold_pready23(hold_pready23), 
        .ca_ff_inprog_1z(ca_ff_inprog), .ca_sysserv_inprog(
        ca_sysserv_inprog), .ca_ss_busy(ca_ss_busy), .sync_out_ack_1z(
        sync_out_ack), .PF_CLK_DIV_C0_0_CLK_OUT(
        PF_CLK_DIV_C0_0_CLK_OUT), .dff(dff));
    GND GND_Z (.Y(GND));
    
endmodule


module PF_SYSTEM_SERVICES_C0(
       dsn_reader_0_APBMaster_PADDR,
       reg_rdata_12,
       reg_rdata_r,
       dsn_reader_0_APBMaster_PWDATA_0,
       dsn_reader_0_APBMaster_PWDATA_2,
       PREADY_1,
       dsn_reader_0_APBMaster_PWRITE,
       dsn_reader_0_APBMaster_PSELx,
       dsn_reader_0_APBMaster_PENABLE,
       apb_rden,
       PF_CLK_DIV_C0_0_CLK_OUT,
       dff
    );
input  [5:2] dsn_reader_0_APBMaster_PADDR;
output [31:0] reg_rdata_12;
output [31:0] reg_rdata_r;
input  dsn_reader_0_APBMaster_PWDATA_0;
input  dsn_reader_0_APBMaster_PWDATA_2;
output PREADY_1;
input  dsn_reader_0_APBMaster_PWRITE;
input  dsn_reader_0_APBMaster_PSELx;
input  dsn_reader_0_APBMaster_PENABLE;
output apb_rden;
input  PF_CLK_DIV_C0_0_CLK_OUT;
input  dff;

    wire GND, VCC;
    
    
        PF_SYSTEM_SERVICES_C0_PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_Z9 
        PF_SYSTEM_SERVICES_C0_0 (.dsn_reader_0_APBMaster_PWDATA_0(
        dsn_reader_0_APBMaster_PWDATA_0), 
        .dsn_reader_0_APBMaster_PWDATA_2(
        dsn_reader_0_APBMaster_PWDATA_2), .reg_rdata_r({
        reg_rdata_r[31], reg_rdata_r[30], reg_rdata_r[29], 
        reg_rdata_r[28], reg_rdata_r[27], reg_rdata_r[26], 
        reg_rdata_r[25], reg_rdata_r[24], reg_rdata_r[23], 
        reg_rdata_r[22], reg_rdata_r[21], reg_rdata_r[20], 
        reg_rdata_r[19], reg_rdata_r[18], reg_rdata_r[17], 
        reg_rdata_r[16], reg_rdata_r[15], reg_rdata_r[14], 
        reg_rdata_r[13], reg_rdata_r[12], reg_rdata_r[11], 
        reg_rdata_r[10], reg_rdata_r[9], reg_rdata_r[8], 
        reg_rdata_r[7], reg_rdata_r[6], reg_rdata_r[5], reg_rdata_r[4], 
        reg_rdata_r[3], reg_rdata_r[2], reg_rdata_r[1], reg_rdata_r[0]})
        , .reg_rdata_12({reg_rdata_12[31], reg_rdata_12[30], 
        reg_rdata_12[29], reg_rdata_12[28], reg_rdata_12[27], 
        reg_rdata_12[26], reg_rdata_12[25], reg_rdata_12[24], 
        reg_rdata_12[23], reg_rdata_12[22], reg_rdata_12[21], 
        reg_rdata_12[20], reg_rdata_12[19], reg_rdata_12[18], 
        reg_rdata_12[17], reg_rdata_12[16], reg_rdata_12[15], 
        reg_rdata_12[14], reg_rdata_12[13], reg_rdata_12[12], 
        reg_rdata_12[11], reg_rdata_12[10], reg_rdata_12[9], 
        reg_rdata_12[8], reg_rdata_12[7], reg_rdata_12[6], 
        reg_rdata_12[5], reg_rdata_12[4], reg_rdata_12[3], 
        reg_rdata_12[2], reg_rdata_12[1], reg_rdata_12[0]}), 
        .dsn_reader_0_APBMaster_PADDR({dsn_reader_0_APBMaster_PADDR[5], 
        dsn_reader_0_APBMaster_PADDR[4], 
        dsn_reader_0_APBMaster_PADDR[3], 
        dsn_reader_0_APBMaster_PADDR[2]}), .dff(dff), 
        .PF_CLK_DIV_C0_0_CLK_OUT(PF_CLK_DIV_C0_0_CLK_OUT), .apb_rden(
        apb_rden), .dsn_reader_0_APBMaster_PENABLE(
        dsn_reader_0_APBMaster_PENABLE), .dsn_reader_0_APBMaster_PSELx(
        dsn_reader_0_APBMaster_PSELx), .dsn_reader_0_APBMaster_PWRITE(
        dsn_reader_0_APBMaster_PWRITE), .PREADY_1(PREADY_1));
    VCC VCC_Z (.Y(VCC));
    GND GND_Z (.Y(GND));
    
endmodule


module PF_OSC_C0_PF_OSC_C0_0_PF_OSC(
       PF_OSC_C0_0_RCOSC_160MHZ_CLK_DIV
    );
output PF_OSC_C0_0_RCOSC_160MHZ_CLK_DIV;

    wire VCC, GND;
    
    VCC VCC_Z (.Y(VCC));
    OSC_RC160MHZ I_OSC_160 (.OSC_160MHZ_ON(VCC), .CLK(
        PF_OSC_C0_0_RCOSC_160MHZ_CLK_DIV));
    GND GND_Z (.Y(GND));
    
endmodule


module PF_OSC_C0(
       PF_OSC_C0_0_RCOSC_160MHZ_CLK_DIV
    );
output PF_OSC_C0_0_RCOSC_160MHZ_CLK_DIV;

    wire GND, VCC;
    
    PF_OSC_C0_PF_OSC_C0_0_PF_OSC PF_OSC_C0_0 (
        .PF_OSC_C0_0_RCOSC_160MHZ_CLK_DIV(
        PF_OSC_C0_0_RCOSC_160MHZ_CLK_DIV));
    VCC VCC_Z (.Y(VCC));
    GND GND_Z (.Y(GND));
    
endmodule


module PF_INIT_MONITOR_C0_PF_INIT_MONITOR_C0_0_PF_INIT_MONITOR(
       PF_INIT_MONITOR_C0_0_DEVICE_INIT_DONE,
       PF_INIT_MONITOR_C0_0_FABRIC_POR_N
    );
output PF_INIT_MONITOR_C0_0_DEVICE_INIT_DONE;
output PF_INIT_MONITOR_C0_0_FABRIC_POR_N;

    wire [11:0] RFU;
    wire GND, VCC, CALIB_STATUS_3, CALIB_INTERRUPT, CALIB_STATUS_2, 
        CALIB_INTERRUPT_0, CALIB_STATUS_1, CALIB_INTERRUPT_1, 
        CALIB_STATUS_5, CALIB_INTERRUPT_2, CALIB_STATUS_4, 
        CALIB_INTERRUPT_3, CALIB_STATUS_0, CALIB_INTERRUPT_4, 
        CALIB_STATUS, CALIB_INTERRUPT_5, GPIO_ACTIVE, HSIO_ACTIVE, 
        PCIE_INIT_DONE, SRAM_INIT_DONE, USRAM_INIT_DONE;
    
    INIT #( .FABRIC_POR_N_SIMULATION_DELAY(1000), .GPIO_ACTIVE_SIMULATION_DELAY(0.000000)
        , .HSIO_ACTIVE_SIMULATION_DELAY(0.000000), .PCIE_INIT_DONE_SIMULATION_DELAY(4000)
        , .RFU_SIMULATION_DELAY(0.000000), .SRAM_INIT_DONE_SIMULATION_DELAY(6000)
        , .UIC_INIT_DONE_SIMULATION_DELAY(12000), .USRAM_INIT_DONE_SIMULATION_DELAY(9000)
         )  I_INIT (.FABRIC_POR_N(PF_INIT_MONITOR_C0_0_FABRIC_POR_N), 
        .GPIO_ACTIVE(GPIO_ACTIVE), .HSIO_ACTIVE(HSIO_ACTIVE), 
        .PCIE_INIT_DONE(PCIE_INIT_DONE), .RFU({RFU[11], RFU[10], 
        RFU[9], RFU[8], RFU[7], RFU[6], RFU[5], RFU[4], RFU[3], RFU[2], 
        RFU[1], RFU[0]}), .SRAM_INIT_DONE(SRAM_INIT_DONE), 
        .UIC_INIT_DONE(PF_INIT_MONITOR_C0_0_DEVICE_INIT_DONE), 
        .USRAM_INIT_DONE(USRAM_INIT_DONE));
    BANKCTRL_HSIO #( .CALIB_STATUS_SIMULATION_DELAY(1000), .BANK_NUMBER("bank7")
        , .PC_REG_CALIB_SOFTRESET(1'b0), .PC_REG_CALIB_PCODE(6'b000000)
        , .PC_REG_CALIB_NCODE(6'b000000), .PC_REG_CALIB_TRIM(1'b0), .PC_REG_CALIB_START(1'b0)
        , .PC_REG_CALIB_LOCK(1'b0), .PC_REG_CALIB_LOAD(1'b0), .PC_REG_CALIB_DIR(1'b0)
        , .PC_REG_CALIB_MOVE_PCODE(1'b0), .PC_REG_CALIB_MOVE_NCODE(1'b0)
        , .PC_CALIB_N_OFFSET(6'b000000), .PC_CALIB_N_OFFSET_DIRECTION(1'b0)
        , .PC_CALIB_P_OFFSET(6'b000000), .PC_CALIB_P_OFFSET_DIRECTION(1'b0)
        , .PC_SLEWR(6'b000000), .PC_SLEWF(6'b000000), .PC_CALIB_ROFFSET(6'b000000)
        , .PC_CALIB_FOFFSET(6'b000000), .PC_CALIB_ROFFSET_DIR(1'b0), .PC_CALIB_FOFFSET_DIR(1'b0)
        , .PC_CALIB_MOVE_SLEWR(1'b0), .PC_CALIB_MOVE_SLEWF(1'b0) )  
        I_BCTRL_HSIO_7 (.CALIB_STATUS(CALIB_STATUS), .CALIB_INTERRUPT(
        CALIB_INTERRUPT_5), .CALIB_DIRECTION(GND), .CALIB_LOAD(VCC), 
        .CALIB_LOCK(GND), .CALIB_MOVE_NCODE(GND), .CALIB_MOVE_PCODE(
        GND), .CALIB_START(GND), .CALIB_MOVE_SLEWR(GND), 
        .CALIB_MOVE_SLEWF(GND));
    BANKCTRL_HSIO #( .CALIB_STATUS_SIMULATION_DELAY(1000), .BANK_NUMBER("bank6")
        , .PC_REG_CALIB_SOFTRESET(1'b0), .PC_REG_CALIB_PCODE(6'b000000)
        , .PC_REG_CALIB_NCODE(6'b000000), .PC_REG_CALIB_TRIM(1'b0), .PC_REG_CALIB_START(1'b0)
        , .PC_REG_CALIB_LOCK(1'b0), .PC_REG_CALIB_LOAD(1'b0), .PC_REG_CALIB_DIR(1'b0)
        , .PC_REG_CALIB_MOVE_PCODE(1'b0), .PC_REG_CALIB_MOVE_NCODE(1'b0)
        , .PC_CALIB_N_OFFSET(6'b000000), .PC_CALIB_N_OFFSET_DIRECTION(1'b0)
        , .PC_CALIB_P_OFFSET(6'b000000), .PC_CALIB_P_OFFSET_DIRECTION(1'b0)
        , .PC_SLEWR(6'b000000), .PC_SLEWF(6'b000000), .PC_CALIB_ROFFSET(6'b000000)
        , .PC_CALIB_FOFFSET(6'b000000), .PC_CALIB_ROFFSET_DIR(1'b0), .PC_CALIB_FOFFSET_DIR(1'b0)
        , .PC_CALIB_MOVE_SLEWR(1'b0), .PC_CALIB_MOVE_SLEWF(1'b0) )  
        I_BCTRL_HSIO_6 (.CALIB_STATUS(CALIB_STATUS_0), 
        .CALIB_INTERRUPT(CALIB_INTERRUPT_4), .CALIB_DIRECTION(GND), 
        .CALIB_LOAD(VCC), .CALIB_LOCK(GND), .CALIB_MOVE_NCODE(GND), 
        .CALIB_MOVE_PCODE(GND), .CALIB_START(GND), .CALIB_MOVE_SLEWR(
        GND), .CALIB_MOVE_SLEWF(GND));
    BANKCTRL_HSIO #( .CALIB_STATUS_SIMULATION_DELAY(1000), .BANK_NUMBER("bank1")
        , .PC_REG_CALIB_SOFTRESET(1'b0), .PC_REG_CALIB_PCODE(6'b000000)
        , .PC_REG_CALIB_NCODE(6'b000000), .PC_REG_CALIB_TRIM(1'b0), .PC_REG_CALIB_START(1'b0)
        , .PC_REG_CALIB_LOCK(1'b0), .PC_REG_CALIB_LOAD(1'b0), .PC_REG_CALIB_DIR(1'b0)
        , .PC_REG_CALIB_MOVE_PCODE(1'b0), .PC_REG_CALIB_MOVE_NCODE(1'b0)
        , .PC_CALIB_N_OFFSET(6'b000000), .PC_CALIB_N_OFFSET_DIRECTION(1'b0)
        , .PC_CALIB_P_OFFSET(6'b000000), .PC_CALIB_P_OFFSET_DIRECTION(1'b0)
        , .PC_SLEWR(6'b000000), .PC_SLEWF(6'b000000), .PC_CALIB_ROFFSET(6'b000000)
        , .PC_CALIB_FOFFSET(6'b000000), .PC_CALIB_ROFFSET_DIR(1'b0), .PC_CALIB_FOFFSET_DIR(1'b0)
        , .PC_CALIB_MOVE_SLEWR(1'b0), .PC_CALIB_MOVE_SLEWF(1'b0) )  
        I_BCTRL_HSIO_1 (.CALIB_STATUS(CALIB_STATUS_4), 
        .CALIB_INTERRUPT(CALIB_INTERRUPT_3), .CALIB_DIRECTION(GND), 
        .CALIB_LOAD(VCC), .CALIB_LOCK(GND), .CALIB_MOVE_NCODE(GND), 
        .CALIB_MOVE_PCODE(GND), .CALIB_START(GND), .CALIB_MOVE_SLEWR(
        GND), .CALIB_MOVE_SLEWF(GND));
    VCC VCC_Z (.Y(VCC));
    BANKCTRL_HSIO #( .CALIB_STATUS_SIMULATION_DELAY(1000), .BANK_NUMBER("bank0")
        , .PC_REG_CALIB_SOFTRESET(1'b0), .PC_REG_CALIB_PCODE(6'b000000)
        , .PC_REG_CALIB_NCODE(6'b000000), .PC_REG_CALIB_TRIM(1'b0), .PC_REG_CALIB_START(1'b0)
        , .PC_REG_CALIB_LOCK(1'b0), .PC_REG_CALIB_LOAD(1'b0), .PC_REG_CALIB_DIR(1'b0)
        , .PC_REG_CALIB_MOVE_PCODE(1'b0), .PC_REG_CALIB_MOVE_NCODE(1'b0)
        , .PC_CALIB_N_OFFSET(6'b000000), .PC_CALIB_N_OFFSET_DIRECTION(1'b0)
        , .PC_CALIB_P_OFFSET(6'b000000), .PC_CALIB_P_OFFSET_DIRECTION(1'b0)
        , .PC_SLEWR(6'b000000), .PC_SLEWF(6'b000000), .PC_CALIB_ROFFSET(6'b000000)
        , .PC_CALIB_FOFFSET(6'b000000), .PC_CALIB_ROFFSET_DIR(1'b0), .PC_CALIB_FOFFSET_DIR(1'b0)
        , .PC_CALIB_MOVE_SLEWR(1'b0), .PC_CALIB_MOVE_SLEWF(1'b0) )  
        I_BCTRL_HSIO_0 (.CALIB_STATUS(CALIB_STATUS_5), 
        .CALIB_INTERRUPT(CALIB_INTERRUPT_2), .CALIB_DIRECTION(GND), 
        .CALIB_LOAD(VCC), .CALIB_LOCK(GND), .CALIB_MOVE_NCODE(GND), 
        .CALIB_MOVE_PCODE(GND), .CALIB_START(GND), .CALIB_MOVE_SLEWR(
        GND), .CALIB_MOVE_SLEWF(GND));
    BANKCTRL_GPIO #( .CALIB_STATUS_SIMULATION_DELAY(1000), .BANK_NUMBER("bank5")
        , .PC_REG_CALIB_SOFTRESET(1'b0), .PC_REG_CALIB_PCODE(6'b000000)
        , .PC_REG_CALIB_NCODE(6'b000000), .PC_REG_CALIB_TRIM(1'b0), .PC_REG_CALIB_START(1'b0)
        , .PC_REG_CALIB_LOCK(1'b0), .PC_REG_CALIB_LOAD(1'b0), .PC_REG_CALIB_DIR(1'b0)
        , .PC_REG_CALIB_MOVE_PCODE(1'b0), .PC_REG_CALIB_MOVE_NCODE(1'b0)
        , .PC_REG_CALIB_DIFFR(4'b0000), .PC_CALIB_MOVE_DIFF(1'b0), .PC_CALIB_D_OFFSET(4'b0000)
        , .PC_CALIB_D_OFFSET_DIRECTION(1'b0), .PC_CALIB_N_OFFSET(6'b000000)
        , .PC_CALIB_N_OFFSET_DIRECTION(1'b0), .PC_CALIB_P_OFFSET(6'b000000)
        , .PC_CALIB_P_OFFSET_DIRECTION(1'b0), .PC_REG_DIFFR_VSEL(2'b00)
         )  I_BCTRL_GPIO_5 (.CALIB_STATUS(CALIB_STATUS_1), 
        .CALIB_INTERRUPT(CALIB_INTERRUPT_1), .CALIB_DIRECTION(GND), 
        .CALIB_LOAD(VCC), .CALIB_LOCK(GND), .CALIB_MOVE_NCODE(GND), 
        .CALIB_MOVE_PCODE(GND), .CALIB_START(GND), 
        .CALIB_MOVE_DIFFR_PVT(GND));
    BANKCTRL_GPIO #( .CALIB_STATUS_SIMULATION_DELAY(1000), .BANK_NUMBER("bank4")
        , .PC_REG_CALIB_SOFTRESET(1'b0), .PC_REG_CALIB_PCODE(6'b000000)
        , .PC_REG_CALIB_NCODE(6'b000000), .PC_REG_CALIB_TRIM(1'b0), .PC_REG_CALIB_START(1'b0)
        , .PC_REG_CALIB_LOCK(1'b0), .PC_REG_CALIB_LOAD(1'b0), .PC_REG_CALIB_DIR(1'b0)
        , .PC_REG_CALIB_MOVE_PCODE(1'b0), .PC_REG_CALIB_MOVE_NCODE(1'b0)
        , .PC_REG_CALIB_DIFFR(4'b0000), .PC_CALIB_MOVE_DIFF(1'b0), .PC_CALIB_D_OFFSET(4'b0000)
        , .PC_CALIB_D_OFFSET_DIRECTION(1'b0), .PC_CALIB_N_OFFSET(6'b000000)
        , .PC_CALIB_N_OFFSET_DIRECTION(1'b0), .PC_CALIB_P_OFFSET(6'b000000)
        , .PC_CALIB_P_OFFSET_DIRECTION(1'b0), .PC_REG_DIFFR_VSEL(2'b00)
         )  I_BCTRL_GPIO_4 (.CALIB_STATUS(CALIB_STATUS_2), 
        .CALIB_INTERRUPT(CALIB_INTERRUPT_0), .CALIB_DIRECTION(GND), 
        .CALIB_LOAD(VCC), .CALIB_LOCK(GND), .CALIB_MOVE_NCODE(GND), 
        .CALIB_MOVE_PCODE(GND), .CALIB_START(GND), 
        .CALIB_MOVE_DIFFR_PVT(GND));
    BANKCTRL_GPIO #( .CALIB_STATUS_SIMULATION_DELAY(1000), .BANK_NUMBER("bank2")
        , .PC_REG_CALIB_SOFTRESET(1'b0), .PC_REG_CALIB_PCODE(6'b000000)
        , .PC_REG_CALIB_NCODE(6'b000000), .PC_REG_CALIB_TRIM(1'b0), .PC_REG_CALIB_START(1'b0)
        , .PC_REG_CALIB_LOCK(1'b0), .PC_REG_CALIB_LOAD(1'b0), .PC_REG_CALIB_DIR(1'b0)
        , .PC_REG_CALIB_MOVE_PCODE(1'b0), .PC_REG_CALIB_MOVE_NCODE(1'b0)
        , .PC_REG_CALIB_DIFFR(4'b0000), .PC_CALIB_MOVE_DIFF(1'b0), .PC_CALIB_D_OFFSET(4'b0000)
        , .PC_CALIB_D_OFFSET_DIRECTION(1'b0), .PC_CALIB_N_OFFSET(6'b000000)
        , .PC_CALIB_N_OFFSET_DIRECTION(1'b0), .PC_CALIB_P_OFFSET(6'b000000)
        , .PC_CALIB_P_OFFSET_DIRECTION(1'b0), .PC_REG_DIFFR_VSEL(2'b00)
         )  I_BCTRL_GPIO_2 (.CALIB_STATUS(CALIB_STATUS_3), 
        .CALIB_INTERRUPT(CALIB_INTERRUPT), .CALIB_DIRECTION(GND), 
        .CALIB_LOAD(VCC), .CALIB_LOCK(GND), .CALIB_MOVE_NCODE(GND), 
        .CALIB_MOVE_PCODE(GND), .CALIB_START(GND), 
        .CALIB_MOVE_DIFFR_PVT(GND));
    GND GND_Z (.Y(GND));
    
endmodule


module PF_INIT_MONITOR_C0(
       PF_INIT_MONITOR_C0_0_FABRIC_POR_N,
       PF_INIT_MONITOR_C0_0_DEVICE_INIT_DONE
    );
output PF_INIT_MONITOR_C0_0_FABRIC_POR_N;
output PF_INIT_MONITOR_C0_0_DEVICE_INIT_DONE;

    wire GND, VCC;
    
    VCC VCC_Z (.Y(VCC));
    PF_INIT_MONITOR_C0_PF_INIT_MONITOR_C0_0_PF_INIT_MONITOR 
        PF_INIT_MONITOR_C0_0 (.PF_INIT_MONITOR_C0_0_DEVICE_INIT_DONE(
        PF_INIT_MONITOR_C0_0_DEVICE_INIT_DONE), 
        .PF_INIT_MONITOR_C0_0_FABRIC_POR_N(
        PF_INIT_MONITOR_C0_0_FABRIC_POR_N));
    GND GND_Z (.Y(GND));
    
endmodule


module COREAPB3_MUXPTOB3(
       dsn_reader_0_APBMaster_PRDATA,
       reg_rdata_12,
       reg_rdata_r,
       apb_rden,
       dsn_reader_0_APBMaster_PREADY,
       dsn_reader_0_APBMaster_PSELx,
       PREADY_1
    );
output [31:0] dsn_reader_0_APBMaster_PRDATA;
input  [31:0] reg_rdata_12;
input  [31:0] reg_rdata_r;
input  apb_rden;
output dsn_reader_0_APBMaster_PREADY;
input  dsn_reader_0_APBMaster_PSELx;
input  PREADY_1;

    wire GND, VCC;
    
    CFG4 #( .INIT(16'hA808) )  \PRDATA[29]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[29]), .C(
        apb_rden), .D(reg_rdata_12[29]), .Y(
        dsn_reader_0_APBMaster_PRDATA[29]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[14]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[14]), .C(
        apb_rden), .D(reg_rdata_12[14]), .Y(
        dsn_reader_0_APBMaster_PRDATA[14]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[4]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[4]), .C(apb_rden)
        , .D(reg_rdata_12[4]), .Y(dsn_reader_0_APBMaster_PRDATA[4]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[25]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[25]), .C(
        apb_rden), .D(reg_rdata_12[25]), .Y(
        dsn_reader_0_APBMaster_PRDATA[25]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[10]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[10]), .C(
        apb_rden), .D(reg_rdata_12[10]), .Y(
        dsn_reader_0_APBMaster_PRDATA[10]));
    CFG2 #( .INIT(4'h7) )  PREADY_u (.A(PREADY_1), .B(
        dsn_reader_0_APBMaster_PSELx), .Y(
        dsn_reader_0_APBMaster_PREADY));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[2]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[2]), .C(apb_rden)
        , .D(reg_rdata_12[2]), .Y(dsn_reader_0_APBMaster_PRDATA[2]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[31]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[31]), .C(
        apb_rden), .D(reg_rdata_12[31]), .Y(
        dsn_reader_0_APBMaster_PRDATA[31]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[1]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[1]), .C(apb_rden)
        , .D(reg_rdata_12[1]), .Y(dsn_reader_0_APBMaster_PRDATA[1]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[8]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[8]), .C(apb_rden)
        , .D(reg_rdata_12[8]), .Y(dsn_reader_0_APBMaster_PRDATA[8]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[12]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[12]), .C(
        apb_rden), .D(reg_rdata_12[12]), .Y(
        dsn_reader_0_APBMaster_PRDATA[12]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[27]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[27]), .C(
        apb_rden), .D(reg_rdata_12[27]), .Y(
        dsn_reader_0_APBMaster_PRDATA[27]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[19]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[19]), .C(
        apb_rden), .D(reg_rdata_12[19]), .Y(
        dsn_reader_0_APBMaster_PRDATA[19]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[23]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[23]), .C(
        apb_rden), .D(reg_rdata_12[23]), .Y(
        dsn_reader_0_APBMaster_PRDATA[23]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[5]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[5]), .C(apb_rden)
        , .D(reg_rdata_12[5]), .Y(dsn_reader_0_APBMaster_PRDATA[5]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[26]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[26]), .C(
        apb_rden), .D(reg_rdata_12[26]), .Y(
        dsn_reader_0_APBMaster_PRDATA[26]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[30]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[30]), .C(
        apb_rden), .D(reg_rdata_12[30]), .Y(
        dsn_reader_0_APBMaster_PRDATA[30]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[15]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[15]), .C(
        apb_rden), .D(reg_rdata_12[15]), .Y(
        dsn_reader_0_APBMaster_PRDATA[15]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[0]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[0]), .C(apb_rden)
        , .D(reg_rdata_12[0]), .Y(dsn_reader_0_APBMaster_PRDATA[0]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[3]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[3]), .C(apb_rden)
        , .D(reg_rdata_12[3]), .Y(dsn_reader_0_APBMaster_PRDATA[3]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[28]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[28]), .C(
        apb_rden), .D(reg_rdata_12[28]), .Y(
        dsn_reader_0_APBMaster_PRDATA[28]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[21]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[21]), .C(
        apb_rden), .D(reg_rdata_12[21]), .Y(
        dsn_reader_0_APBMaster_PRDATA[21]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[17]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[17]), .C(
        apb_rden), .D(reg_rdata_12[17]), .Y(
        dsn_reader_0_APBMaster_PRDATA[17]));
    GND GND_Z (.Y(GND));
    VCC VCC_Z (.Y(VCC));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[24]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[24]), .C(
        apb_rden), .D(reg_rdata_12[24]), .Y(
        dsn_reader_0_APBMaster_PRDATA[24]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[9]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[9]), .C(apb_rden)
        , .D(reg_rdata_12[9]), .Y(dsn_reader_0_APBMaster_PRDATA[9]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[6]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[6]), .C(apb_rden)
        , .D(reg_rdata_12[6]), .Y(dsn_reader_0_APBMaster_PRDATA[6]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[13]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[13]), .C(
        apb_rden), .D(reg_rdata_12[13]), .Y(
        dsn_reader_0_APBMaster_PRDATA[13]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[16]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[16]), .C(
        apb_rden), .D(reg_rdata_12[16]), .Y(
        dsn_reader_0_APBMaster_PRDATA[16]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[20]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[20]), .C(
        apb_rden), .D(reg_rdata_12[20]), .Y(
        dsn_reader_0_APBMaster_PRDATA[20]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[7]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[7]), .C(apb_rden)
        , .D(reg_rdata_12[7]), .Y(dsn_reader_0_APBMaster_PRDATA[7]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[18]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[18]), .C(
        apb_rden), .D(reg_rdata_12[18]), .Y(
        dsn_reader_0_APBMaster_PRDATA[18]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[11]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[11]), .C(
        apb_rden), .D(reg_rdata_12[11]), .Y(
        dsn_reader_0_APBMaster_PRDATA[11]));
    CFG4 #( .INIT(16'hA808) )  \PRDATA[22]  (.A(
        dsn_reader_0_APBMaster_PSELx), .B(reg_rdata_r[22]), .C(
        apb_rden), .D(reg_rdata_12[22]), .Y(
        dsn_reader_0_APBMaster_PRDATA[22]));
    
endmodule


module CoreAPB3_Z1(
       reg_rdata_r,
       reg_rdata_12,
       dsn_reader_0_APBMaster_PRDATA,
       PREADY_1,
       dsn_reader_0_APBMaster_PSELx,
       dsn_reader_0_APBMaster_PREADY,
       apb_rden
    );
input  [31:0] reg_rdata_r;
input  [31:0] reg_rdata_12;
output [31:0] dsn_reader_0_APBMaster_PRDATA;
input  PREADY_1;
input  dsn_reader_0_APBMaster_PSELx;
output dsn_reader_0_APBMaster_PREADY;
input  apb_rden;

    wire GND, VCC;
    
    COREAPB3_MUXPTOB3 u_mux_p_to_b3 (.dsn_reader_0_APBMaster_PRDATA({
        dsn_reader_0_APBMaster_PRDATA[31], 
        dsn_reader_0_APBMaster_PRDATA[30], 
        dsn_reader_0_APBMaster_PRDATA[29], 
        dsn_reader_0_APBMaster_PRDATA[28], 
        dsn_reader_0_APBMaster_PRDATA[27], 
        dsn_reader_0_APBMaster_PRDATA[26], 
        dsn_reader_0_APBMaster_PRDATA[25], 
        dsn_reader_0_APBMaster_PRDATA[24], 
        dsn_reader_0_APBMaster_PRDATA[23], 
        dsn_reader_0_APBMaster_PRDATA[22], 
        dsn_reader_0_APBMaster_PRDATA[21], 
        dsn_reader_0_APBMaster_PRDATA[20], 
        dsn_reader_0_APBMaster_PRDATA[19], 
        dsn_reader_0_APBMaster_PRDATA[18], 
        dsn_reader_0_APBMaster_PRDATA[17], 
        dsn_reader_0_APBMaster_PRDATA[16], 
        dsn_reader_0_APBMaster_PRDATA[15], 
        dsn_reader_0_APBMaster_PRDATA[14], 
        dsn_reader_0_APBMaster_PRDATA[13], 
        dsn_reader_0_APBMaster_PRDATA[12], 
        dsn_reader_0_APBMaster_PRDATA[11], 
        dsn_reader_0_APBMaster_PRDATA[10], 
        dsn_reader_0_APBMaster_PRDATA[9], 
        dsn_reader_0_APBMaster_PRDATA[8], 
        dsn_reader_0_APBMaster_PRDATA[7], 
        dsn_reader_0_APBMaster_PRDATA[6], 
        dsn_reader_0_APBMaster_PRDATA[5], 
        dsn_reader_0_APBMaster_PRDATA[4], 
        dsn_reader_0_APBMaster_PRDATA[3], 
        dsn_reader_0_APBMaster_PRDATA[2], 
        dsn_reader_0_APBMaster_PRDATA[1], 
        dsn_reader_0_APBMaster_PRDATA[0]}), .reg_rdata_12({
        reg_rdata_12[31], reg_rdata_12[30], reg_rdata_12[29], 
        reg_rdata_12[28], reg_rdata_12[27], reg_rdata_12[26], 
        reg_rdata_12[25], reg_rdata_12[24], reg_rdata_12[23], 
        reg_rdata_12[22], reg_rdata_12[21], reg_rdata_12[20], 
        reg_rdata_12[19], reg_rdata_12[18], reg_rdata_12[17], 
        reg_rdata_12[16], reg_rdata_12[15], reg_rdata_12[14], 
        reg_rdata_12[13], reg_rdata_12[12], reg_rdata_12[11], 
        reg_rdata_12[10], reg_rdata_12[9], reg_rdata_12[8], 
        reg_rdata_12[7], reg_rdata_12[6], reg_rdata_12[5], 
        reg_rdata_12[4], reg_rdata_12[3], reg_rdata_12[2], 
        reg_rdata_12[1], reg_rdata_12[0]}), .reg_rdata_r({
        reg_rdata_r[31], reg_rdata_r[30], reg_rdata_r[29], 
        reg_rdata_r[28], reg_rdata_r[27], reg_rdata_r[26], 
        reg_rdata_r[25], reg_rdata_r[24], reg_rdata_r[23], 
        reg_rdata_r[22], reg_rdata_r[21], reg_rdata_r[20], 
        reg_rdata_r[19], reg_rdata_r[18], reg_rdata_r[17], 
        reg_rdata_r[16], reg_rdata_r[15], reg_rdata_r[14], 
        reg_rdata_r[13], reg_rdata_r[12], reg_rdata_r[11], 
        reg_rdata_r[10], reg_rdata_r[9], reg_rdata_r[8], 
        reg_rdata_r[7], reg_rdata_r[6], reg_rdata_r[5], reg_rdata_r[4], 
        reg_rdata_r[3], reg_rdata_r[2], reg_rdata_r[1], reg_rdata_r[0]})
        , .apb_rden(apb_rden), .dsn_reader_0_APBMaster_PREADY(
        dsn_reader_0_APBMaster_PREADY), .dsn_reader_0_APBMaster_PSELx(
        dsn_reader_0_APBMaster_PSELx), .PREADY_1(PREADY_1));
    VCC VCC_Z (.Y(VCC));
    GND GND_Z (.Y(GND));
    
endmodule


module CoreAPB3_C0(
       dsn_reader_0_APBMaster_PRDATA,
       reg_rdata_12,
       reg_rdata_r,
       apb_rden,
       dsn_reader_0_APBMaster_PREADY,
       dsn_reader_0_APBMaster_PSELx,
       PREADY_1
    );
output [31:0] dsn_reader_0_APBMaster_PRDATA;
input  [31:0] reg_rdata_12;
input  [31:0] reg_rdata_r;
input  apb_rden;
output dsn_reader_0_APBMaster_PREADY;
input  dsn_reader_0_APBMaster_PSELx;
input  PREADY_1;

    wire GND, VCC;
    
    CoreAPB3_Z1 CoreAPB3_C0_0 (.reg_rdata_r({reg_rdata_r[31], 
        reg_rdata_r[30], reg_rdata_r[29], reg_rdata_r[28], 
        reg_rdata_r[27], reg_rdata_r[26], reg_rdata_r[25], 
        reg_rdata_r[24], reg_rdata_r[23], reg_rdata_r[22], 
        reg_rdata_r[21], reg_rdata_r[20], reg_rdata_r[19], 
        reg_rdata_r[18], reg_rdata_r[17], reg_rdata_r[16], 
        reg_rdata_r[15], reg_rdata_r[14], reg_rdata_r[13], 
        reg_rdata_r[12], reg_rdata_r[11], reg_rdata_r[10], 
        reg_rdata_r[9], reg_rdata_r[8], reg_rdata_r[7], reg_rdata_r[6], 
        reg_rdata_r[5], reg_rdata_r[4], reg_rdata_r[3], reg_rdata_r[2], 
        reg_rdata_r[1], reg_rdata_r[0]}), .reg_rdata_12({
        reg_rdata_12[31], reg_rdata_12[30], reg_rdata_12[29], 
        reg_rdata_12[28], reg_rdata_12[27], reg_rdata_12[26], 
        reg_rdata_12[25], reg_rdata_12[24], reg_rdata_12[23], 
        reg_rdata_12[22], reg_rdata_12[21], reg_rdata_12[20], 
        reg_rdata_12[19], reg_rdata_12[18], reg_rdata_12[17], 
        reg_rdata_12[16], reg_rdata_12[15], reg_rdata_12[14], 
        reg_rdata_12[13], reg_rdata_12[12], reg_rdata_12[11], 
        reg_rdata_12[10], reg_rdata_12[9], reg_rdata_12[8], 
        reg_rdata_12[7], reg_rdata_12[6], reg_rdata_12[5], 
        reg_rdata_12[4], reg_rdata_12[3], reg_rdata_12[2], 
        reg_rdata_12[1], reg_rdata_12[0]}), 
        .dsn_reader_0_APBMaster_PRDATA({
        dsn_reader_0_APBMaster_PRDATA[31], 
        dsn_reader_0_APBMaster_PRDATA[30], 
        dsn_reader_0_APBMaster_PRDATA[29], 
        dsn_reader_0_APBMaster_PRDATA[28], 
        dsn_reader_0_APBMaster_PRDATA[27], 
        dsn_reader_0_APBMaster_PRDATA[26], 
        dsn_reader_0_APBMaster_PRDATA[25], 
        dsn_reader_0_APBMaster_PRDATA[24], 
        dsn_reader_0_APBMaster_PRDATA[23], 
        dsn_reader_0_APBMaster_PRDATA[22], 
        dsn_reader_0_APBMaster_PRDATA[21], 
        dsn_reader_0_APBMaster_PRDATA[20], 
        dsn_reader_0_APBMaster_PRDATA[19], 
        dsn_reader_0_APBMaster_PRDATA[18], 
        dsn_reader_0_APBMaster_PRDATA[17], 
        dsn_reader_0_APBMaster_PRDATA[16], 
        dsn_reader_0_APBMaster_PRDATA[15], 
        dsn_reader_0_APBMaster_PRDATA[14], 
        dsn_reader_0_APBMaster_PRDATA[13], 
        dsn_reader_0_APBMaster_PRDATA[12], 
        dsn_reader_0_APBMaster_PRDATA[11], 
        dsn_reader_0_APBMaster_PRDATA[10], 
        dsn_reader_0_APBMaster_PRDATA[9], 
        dsn_reader_0_APBMaster_PRDATA[8], 
        dsn_reader_0_APBMaster_PRDATA[7], 
        dsn_reader_0_APBMaster_PRDATA[6], 
        dsn_reader_0_APBMaster_PRDATA[5], 
        dsn_reader_0_APBMaster_PRDATA[4], 
        dsn_reader_0_APBMaster_PRDATA[3], 
        dsn_reader_0_APBMaster_PRDATA[2], 
        dsn_reader_0_APBMaster_PRDATA[1], 
        dsn_reader_0_APBMaster_PRDATA[0]}), .PREADY_1(PREADY_1), 
        .dsn_reader_0_APBMaster_PSELx(dsn_reader_0_APBMaster_PSELx), 
        .dsn_reader_0_APBMaster_PREADY(dsn_reader_0_APBMaster_PREADY), 
        .apb_rden(apb_rden));
    VCC VCC_Z (.Y(VCC));
    GND GND_Z (.Y(GND));
    
endmodule


module PF_CLK_DIV_C0_PF_CLK_DIV_C0_0_PF_CLK_DIV(
       PF_OSC_C0_0_RCOSC_160MHZ_CLK_DIV,
       PF_CLK_DIV_C0_0_CLK_OUT
    );
input  PF_OSC_C0_0_RCOSC_160MHZ_CLK_DIV;
output PF_CLK_DIV_C0_0_CLK_OUT;

    wire Y_DIV, VCC, GND;
    
    ICB_CLKDIV #( .DIVIDER(3'b100) )  I_CD (.RST_N(VCC), .BIT_SLIP(GND)
        , .A(PF_OSC_C0_0_RCOSC_160MHZ_CLK_DIV), .Y_DIV(Y_DIV));
    VCC VCC_Z (.Y(VCC));
    CLKINT I_CD_RNIF7QJ (.A(Y_DIV), .Y(PF_CLK_DIV_C0_0_CLK_OUT));
    GND GND_Z (.Y(GND));
    
endmodule


module PF_CLK_DIV_C0(
       PF_CLK_DIV_C0_0_CLK_OUT,
       PF_OSC_C0_0_RCOSC_160MHZ_CLK_DIV
    );
output PF_CLK_DIV_C0_0_CLK_OUT;
input  PF_OSC_C0_0_RCOSC_160MHZ_CLK_DIV;

    wire GND, VCC;
    
    VCC VCC_Z (.Y(VCC));
    PF_CLK_DIV_C0_PF_CLK_DIV_C0_0_PF_CLK_DIV PF_CLK_DIV_C0_0 (
        .PF_OSC_C0_0_RCOSC_160MHZ_CLK_DIV(
        PF_OSC_C0_0_RCOSC_160MHZ_CLK_DIV), .PF_CLK_DIV_C0_0_CLK_OUT(
        PF_CLK_DIV_C0_0_CLK_OUT));
    GND GND_Z (.Y(GND));
    
endmodule


module dsn_top(
       start,
       done,
       pass
    );
input  start;
output done;
output pass;

    wire [127:0] dsn;
    wire [15:0] service_status;
    wire [7:0] error_code;
    wire [5:2] dsn_reader_0_APBMaster_PADDR;
    wire [2:0] dsn_reader_0_APBMaster_PWDATA;
    wire [31:0] APBS_PADDR;
    wire [31:1] APBS_PWDATA;
    wire [31:0] dsn_reader_0_APBMaster_PRDATA;
    wire [31:0] 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12;
    wire [31:0] 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r;
    wire busy, fail, dsn_reader_0_APBMaster_PENABLE, 
        dsn_reader_0_APBMaster_PWRITE, PF_CLK_DIV_C0_0_CLK_OUT, 
        PF_INIT_MONITOR_C0_0_FABRIC_POR_N, 
        PF_INIT_MONITOR_C0_0_DEVICE_INIT_DONE, start_sync_0_start_out, 
        VCC, GND, CORERESET_PF_C0_0_CORERESET_PF_C0_0_dff, 
        dsn_reader_0_APBMaster_PSELx, dsn_reader_0_APBMaster_PREADY, 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_apb_rden, 
        start_c, done_c, pass_c, 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_PREADY_1, 
        PF_OSC_C0_0_RCOSC_160MHZ_CLK_DIV;
    
    GND GND_Z (.Y(GND));
    OUTBUF pass_obuf (.D(pass_c), .PAD(pass));
    dsn_reader_Z3 dsn_reader_0 (.clk(PF_CLK_DIV_C0_0_CLK_OUT), .resetn(
        GND), .start(start_sync_0_start_out), .busy(busy), .done(
        done_c), .pass(pass_c), .fail(fail), .dsn({dsn[127], dsn[126], 
        dsn[125], dsn[124], dsn[123], dsn[122], dsn[121], dsn[120], 
        dsn[119], dsn[118], dsn[117], dsn[116], dsn[115], dsn[114], 
        dsn[113], dsn[112], dsn[111], dsn[110], dsn[109], dsn[108], 
        dsn[107], dsn[106], dsn[105], dsn[104], dsn[103], dsn[102], 
        dsn[101], dsn[100], dsn[99], dsn[98], dsn[97], dsn[96], 
        dsn[95], dsn[94], dsn[93], dsn[92], dsn[91], dsn[90], dsn[89], 
        dsn[88], dsn[87], dsn[86], dsn[85], dsn[84], dsn[83], dsn[82], 
        dsn[81], dsn[80], dsn[79], dsn[78], dsn[77], dsn[76], dsn[75], 
        dsn[74], dsn[73], dsn[72], dsn[71], dsn[70], dsn[69], dsn[68], 
        dsn[67], dsn[66], dsn[65], dsn[64], dsn[63], dsn[62], dsn[61], 
        dsn[60], dsn[59], dsn[58], dsn[57], dsn[56], dsn[55], dsn[54], 
        dsn[53], dsn[52], dsn[51], dsn[50], dsn[49], dsn[48], dsn[47], 
        dsn[46], dsn[45], dsn[44], dsn[43], dsn[42], dsn[41], dsn[40], 
        dsn[39], dsn[38], dsn[37], dsn[36], dsn[35], dsn[34], dsn[33], 
        dsn[32], dsn[31], dsn[30], dsn[29], dsn[28], dsn[27], dsn[26], 
        dsn[25], dsn[24], dsn[23], dsn[22], dsn[21], dsn[20], dsn[19], 
        dsn[18], dsn[17], dsn[16], dsn[15], dsn[14], dsn[13], dsn[12], 
        dsn[11], dsn[10], dsn[9], dsn[8], dsn[7], dsn[6], dsn[5], 
        dsn[4], dsn[3], dsn[2], dsn[1], dsn[0]}), .service_status({
        service_status[15], service_status[14], service_status[13], 
        service_status[12], service_status[11], service_status[10], 
        service_status[9], service_status[8], service_status[7], 
        service_status[6], service_status[5], service_status[4], 
        service_status[3], service_status[2], service_status[1], 
        service_status[0]}), .error_code({error_code[7], error_code[6], 
        error_code[5], error_code[4], error_code[3], error_code[2], 
        error_code[1], error_code[0]}), .APBS_PSEL(
        dsn_reader_0_APBMaster_PSELx), .APBS_PENABLE(
        dsn_reader_0_APBMaster_PENABLE), .APBS_PWRITE(
        dsn_reader_0_APBMaster_PWRITE), .APBS_PADDR({APBS_PADDR[31], 
        APBS_PADDR[30], APBS_PADDR[29], APBS_PADDR[28], APBS_PADDR[27], 
        APBS_PADDR[26], APBS_PADDR[25], APBS_PADDR[24], APBS_PADDR[23], 
        APBS_PADDR[22], APBS_PADDR[21], APBS_PADDR[20], APBS_PADDR[19], 
        APBS_PADDR[18], APBS_PADDR[17], APBS_PADDR[16], APBS_PADDR[15], 
        APBS_PADDR[14], APBS_PADDR[13], APBS_PADDR[12], APBS_PADDR[11], 
        APBS_PADDR[10], APBS_PADDR[9], APBS_PADDR[8], APBS_PADDR[7], 
        APBS_PADDR[6], dsn_reader_0_APBMaster_PADDR[5], 
        dsn_reader_0_APBMaster_PADDR[4], 
        dsn_reader_0_APBMaster_PADDR[3], 
        dsn_reader_0_APBMaster_PADDR[2], APBS_PADDR[1], APBS_PADDR[0]})
        , .APBS_PWDATA({APBS_PWDATA[31], APBS_PWDATA[30], 
        APBS_PWDATA[29], APBS_PWDATA[28], APBS_PWDATA[27], 
        APBS_PWDATA[26], APBS_PWDATA[25], APBS_PWDATA[24], 
        APBS_PWDATA[23], APBS_PWDATA[22], APBS_PWDATA[21], 
        APBS_PWDATA[20], APBS_PWDATA[19], APBS_PWDATA[18], 
        APBS_PWDATA[17], APBS_PWDATA[16], APBS_PWDATA[15], 
        APBS_PWDATA[14], APBS_PWDATA[13], APBS_PWDATA[12], 
        APBS_PWDATA[11], APBS_PWDATA[10], APBS_PWDATA[9], 
        APBS_PWDATA[8], APBS_PWDATA[7], APBS_PWDATA[6], APBS_PWDATA[5], 
        APBS_PWDATA[4], APBS_PWDATA[3], 
        dsn_reader_0_APBMaster_PWDATA[2], APBS_PWDATA[1], 
        dsn_reader_0_APBMaster_PWDATA[0]}), .APBS_PRDATA({
        dsn_reader_0_APBMaster_PRDATA[31], 
        dsn_reader_0_APBMaster_PRDATA[30], 
        dsn_reader_0_APBMaster_PRDATA[29], 
        dsn_reader_0_APBMaster_PRDATA[28], 
        dsn_reader_0_APBMaster_PRDATA[27], 
        dsn_reader_0_APBMaster_PRDATA[26], 
        dsn_reader_0_APBMaster_PRDATA[25], 
        dsn_reader_0_APBMaster_PRDATA[24], 
        dsn_reader_0_APBMaster_PRDATA[23], 
        dsn_reader_0_APBMaster_PRDATA[22], 
        dsn_reader_0_APBMaster_PRDATA[21], 
        dsn_reader_0_APBMaster_PRDATA[20], 
        dsn_reader_0_APBMaster_PRDATA[19], 
        dsn_reader_0_APBMaster_PRDATA[18], 
        dsn_reader_0_APBMaster_PRDATA[17], 
        dsn_reader_0_APBMaster_PRDATA[16], 
        dsn_reader_0_APBMaster_PRDATA[15], 
        dsn_reader_0_APBMaster_PRDATA[14], 
        dsn_reader_0_APBMaster_PRDATA[13], 
        dsn_reader_0_APBMaster_PRDATA[12], 
        dsn_reader_0_APBMaster_PRDATA[11], 
        dsn_reader_0_APBMaster_PRDATA[10], 
        dsn_reader_0_APBMaster_PRDATA[9], 
        dsn_reader_0_APBMaster_PRDATA[8], 
        dsn_reader_0_APBMaster_PRDATA[7], 
        dsn_reader_0_APBMaster_PRDATA[6], 
        dsn_reader_0_APBMaster_PRDATA[5], 
        dsn_reader_0_APBMaster_PRDATA[4], 
        dsn_reader_0_APBMaster_PRDATA[3], 
        dsn_reader_0_APBMaster_PRDATA[2], 
        dsn_reader_0_APBMaster_PRDATA[1], 
        dsn_reader_0_APBMaster_PRDATA[0]}), .APBS_PREADY(
        dsn_reader_0_APBMaster_PREADY), .APBS_PSLVERR(GND), .dff_arst(
        CORERESET_PF_C0_0_CORERESET_PF_C0_0_dff));
    CORERESET_PF_C0 CORERESET_PF_C0_0 (.PF_CLK_DIV_C0_0_CLK_OUT(
        PF_CLK_DIV_C0_0_CLK_OUT), .dff(
        CORERESET_PF_C0_0_CORERESET_PF_C0_0_dff), 
        .PF_INIT_MONITOR_C0_0_DEVICE_INIT_DONE(
        PF_INIT_MONITOR_C0_0_DEVICE_INIT_DONE), 
        .PF_INIT_MONITOR_C0_0_FABRIC_POR_N(
        PF_INIT_MONITOR_C0_0_FABRIC_POR_N));
    start_sync start_sync_0 (.start_c(start_c), 
        .PF_CLK_DIV_C0_0_CLK_OUT(PF_CLK_DIV_C0_0_CLK_OUT), .dff(
        CORERESET_PF_C0_0_CORERESET_PF_C0_0_dff), 
        .start_sync_0_start_out(start_sync_0_start_out));
    PF_SYSTEM_SERVICES_C0 PF_SYSTEM_SERVICES_C0_0 (
        .dsn_reader_0_APBMaster_PADDR({dsn_reader_0_APBMaster_PADDR[5], 
        dsn_reader_0_APBMaster_PADDR[4], 
        dsn_reader_0_APBMaster_PADDR[3], 
        dsn_reader_0_APBMaster_PADDR[2]}), .reg_rdata_12({
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[31], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[30], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[29], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[28], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[27], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[26], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[25], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[24], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[23], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[22], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[21], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[20], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[19], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[18], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[17], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[16], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[15], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[14], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[13], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[12], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[11], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[10], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[9], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[8], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[7], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[6], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[5], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[4], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[3], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[2], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[1], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[0]})
        , .reg_rdata_r({
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[31], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[30], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[29], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[28], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[27], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[26], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[25], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[24], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[23], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[22], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[21], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[20], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[19], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[18], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[17], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[16], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[15], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[14], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[13], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[12], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[11], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[10], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[9], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[8], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[7], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[6], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[5], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[4], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[3], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[2], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[1], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[0]})
        , .dsn_reader_0_APBMaster_PWDATA_0(
        dsn_reader_0_APBMaster_PWDATA[0]), 
        .dsn_reader_0_APBMaster_PWDATA_2(
        dsn_reader_0_APBMaster_PWDATA[2]), .PREADY_1(
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_PREADY_1)
        , .dsn_reader_0_APBMaster_PWRITE(dsn_reader_0_APBMaster_PWRITE)
        , .dsn_reader_0_APBMaster_PSELx(dsn_reader_0_APBMaster_PSELx), 
        .dsn_reader_0_APBMaster_PENABLE(dsn_reader_0_APBMaster_PENABLE)
        , .apb_rden(
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_apb_rden)
        , .PF_CLK_DIV_C0_0_CLK_OUT(PF_CLK_DIV_C0_0_CLK_OUT), .dff(
        CORERESET_PF_C0_0_CORERESET_PF_C0_0_dff));
    PF_OSC_C0 PF_OSC_C0_0 (.PF_OSC_C0_0_RCOSC_160MHZ_CLK_DIV(
        PF_OSC_C0_0_RCOSC_160MHZ_CLK_DIV));
    VCC VCC_Z (.Y(VCC));
    INBUF start_ibuf (.PAD(start), .Y(start_c));
    PF_INIT_MONITOR_C0 PF_INIT_MONITOR_C0_0 (
        .PF_INIT_MONITOR_C0_0_FABRIC_POR_N(
        PF_INIT_MONITOR_C0_0_FABRIC_POR_N), 
        .PF_INIT_MONITOR_C0_0_DEVICE_INIT_DONE(
        PF_INIT_MONITOR_C0_0_DEVICE_INIT_DONE));
    CoreAPB3_C0 CoreAPB3_C0_0 (.dsn_reader_0_APBMaster_PRDATA({
        dsn_reader_0_APBMaster_PRDATA[31], 
        dsn_reader_0_APBMaster_PRDATA[30], 
        dsn_reader_0_APBMaster_PRDATA[29], 
        dsn_reader_0_APBMaster_PRDATA[28], 
        dsn_reader_0_APBMaster_PRDATA[27], 
        dsn_reader_0_APBMaster_PRDATA[26], 
        dsn_reader_0_APBMaster_PRDATA[25], 
        dsn_reader_0_APBMaster_PRDATA[24], 
        dsn_reader_0_APBMaster_PRDATA[23], 
        dsn_reader_0_APBMaster_PRDATA[22], 
        dsn_reader_0_APBMaster_PRDATA[21], 
        dsn_reader_0_APBMaster_PRDATA[20], 
        dsn_reader_0_APBMaster_PRDATA[19], 
        dsn_reader_0_APBMaster_PRDATA[18], 
        dsn_reader_0_APBMaster_PRDATA[17], 
        dsn_reader_0_APBMaster_PRDATA[16], 
        dsn_reader_0_APBMaster_PRDATA[15], 
        dsn_reader_0_APBMaster_PRDATA[14], 
        dsn_reader_0_APBMaster_PRDATA[13], 
        dsn_reader_0_APBMaster_PRDATA[12], 
        dsn_reader_0_APBMaster_PRDATA[11], 
        dsn_reader_0_APBMaster_PRDATA[10], 
        dsn_reader_0_APBMaster_PRDATA[9], 
        dsn_reader_0_APBMaster_PRDATA[8], 
        dsn_reader_0_APBMaster_PRDATA[7], 
        dsn_reader_0_APBMaster_PRDATA[6], 
        dsn_reader_0_APBMaster_PRDATA[5], 
        dsn_reader_0_APBMaster_PRDATA[4], 
        dsn_reader_0_APBMaster_PRDATA[3], 
        dsn_reader_0_APBMaster_PRDATA[2], 
        dsn_reader_0_APBMaster_PRDATA[1], 
        dsn_reader_0_APBMaster_PRDATA[0]}), .reg_rdata_12({
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[31], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[30], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[29], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[28], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[27], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[26], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[25], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[24], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[23], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[22], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[21], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[20], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[19], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[18], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[17], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[16], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[15], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[14], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[13], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[12], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[11], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[10], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[9], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[8], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[7], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[6], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[5], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[4], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[3], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[2], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[1], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_12[0]})
        , .reg_rdata_r({
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[31], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[30], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[29], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[28], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[27], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[26], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[25], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[24], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[23], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[22], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[21], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[20], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[19], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[18], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[17], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[16], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[15], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[14], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[13], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[12], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[11], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[10], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[9], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[8], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[7], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[6], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[5], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[4], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[3], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[2], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[1], 
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_reg_rdata_r[0]})
        , .apb_rden(
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_apb_rden)
        , .dsn_reader_0_APBMaster_PREADY(dsn_reader_0_APBMaster_PREADY)
        , .dsn_reader_0_APBMaster_PSELx(dsn_reader_0_APBMaster_PSELx), 
        .PREADY_1(
        PF_SYSTEM_SERVICES_C0_0_PF_SYSTEM_SERVICES_C0_0_u_CoreSysServices_PF_APBS_PREADY_1)
        );
    PF_CLK_DIV_C0 PF_CLK_DIV_C0_0 (.PF_CLK_DIV_C0_0_CLK_OUT(
        PF_CLK_DIV_C0_0_CLK_OUT), .PF_OSC_C0_0_RCOSC_160MHZ_CLK_DIV(
        PF_OSC_C0_0_RCOSC_160MHZ_CLK_DIV));
    OUTBUF done_obuf (.D(done_c), .PAD(done));
    
endmodule
