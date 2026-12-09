# How to Read the 128-bit Device Serial Number of a PolarFire FPGA Using Libero SoC and SmartDebug

**Publication Status:** KB draft for technical review. Not published.

**Article Number:** To be assigned.

**Title:** How to Read the 128-bit Device Serial Number of a PolarFire FPGA Using Libero SoC and SmartDebug

**Article URL:** To be assigned after publication.

**URL Name:** How-to-Read-the-128-bit-Device-Serial-Number-of-a-PolarFire-FPGA-Using-Libero-SoC-and-SmartDebug

**Devices:** PolarFire FPGA, MPF300TS, PF_SYSTEM_SERVICES, CoreAPB3, SmartDebug

**Software:** Libero SoC 2025.1

**Draft Date:** December 8, 2026

## Question

How can I use a ready-made Libero project to read the unique 128-bit Device Serial Number (DSN) of a PolarFire FPGA, observe DONE and PASS LEDs, and view the complete value in SmartDebug without a processor or UART?

## Answer

### Introduction

The PolarFire System Controller provides a Serial Number Service that returns the FPGA's 16-byte DSN. This example uses Verilog logic in FPGA fabric to request that service through an APB3 initiator, CoreAPB3, and PF_SYSTEM_SERVICES. The four returned 32-bit words are stored in an internal register named `dsn[127:0]`.

The project is supplied as a complete ZIP file. Users extract the project, open its `.prjx` file in **Libero SoC 2025.1**, and use the graphical Design Flow. No user-written Tcl script, command-line build, Mi-V processor, MSS, HSS, SoftConsole application, or UART is required.

The reference design uses SW11 DIP1 as START and two LEDs as DONE/PASS. SmartDebug Active Probes read the internal DSN through JTAG; the 128-bit bus is not routed to FPGA package pins. This is a latched-value read, not Identify ME waveform acquisition, and does not require Identify instrumentation or Fabric Hardware Breakpoint insertion.

### Prerequisites

- Libero SoC 2025.1 with a suitable license and FlashPro drivers.
- The complete `PolarFire_DSN_Reader` project ZIP supplied with this article.
- The reference MPF300TS evaluation board with the FCG1152I target used by the project.
- A FlashPro5 JTAG connection and board power.
- User Debug Access and Active Probes permitted by the device security configuration.
- A supported ModelSim/Questa installation only if the optional RTL simulation is performed.

**Project download:** [Full Libero 2025.1 project ZIP](https://github.com/adityagoswami-FPGA/polarfire-dsn-reader/raw/refs/heads/main/docs/kb/downloads/PolarFire_DSN_Reader_Libero_2025_1.zip)

*The project owner confirmed redistribution approval. After extraction, cached
tool stages may report settings/input changes, and some generated metadata
retains machine paths. Registered source files resolved in an independent
extraction, but run the required GUI flow after relocation rather than assuming
the archive preserves an all-green cached build on every computer.*

Use the full, preconfigured project, not a source-only archive. Pin assignments in this article are specific to the reference board; verify the schematic before using another board. Libero 2025.2 migration is outside this procedure and is not required for the current demonstration.

### Download and Open the Project

**Step 1. Download and extract the full project ZIP.**

Extract the complete archive to a local folder with write permission. Do not run Libero directly against files still inside the ZIP. Keep the original sNVM demonstration project separate.

**Step 2. Open the supplied project in Libero SoC 2025.1.**

Select **File > Open Project** and choose `PolarFire_DSN_Reader.prjx` from the extracted directory. Do not create a new project or recreate the SmartDesign.

Confirm that the root is `dsn_top` and the device is MPF300TS-FCG1152I, industrial range, standard speed grade, and 1.0 V core supply. If Libero reports missing linked source files, stop and check the extracted archive; do not browse back to the author's computer directories.

![Image 01 placeholder: open project, root dsn_top, and MPF300TS-FCG1152I target](assets/01-project-open-placeholder.svg)

*Image 01: Insert a Libero screenshot showing the opened project, root `dsn_top`, and selected device. Avoid unrelated windows or private paths.*

### Review the Supplied Design

**Step 3. Open and inspect the `dsn_top` SmartDesign.**

The connections are already provided:

```text
START -> two-stage synchronizer -> DSN reader FSM -> APB3 initiator
      -> CoreAPB3 slot 0 -> PF_SYSTEM_SERVICES -> System Controller

Returned mailbox data -> dsn[127:0] -> SmartDebug Active Probes
```

PF_OSC supplies the nominal 160 MHz RC oscillator and PF_CLK_DIV divides it by four for a nominal 40 MHz fabric clock. PF_INIT_MONITOR and CORERESET_PF provide initialization-aware reset. Only START, DONE, and PASS are external ports.

![Image 02 placeholder: complete DSN SmartDesign](assets/02-smartdesign-placeholder.svg)

*Image 02: Insert the complete SmartDesign, including clock/reset, synchronizer, DSN reader, CoreAPB3, PF_SYSTEM_SERVICES, and the three top-level ports.*

**Step 4. Confirm that only Serial Number Service is enabled.**

Open the PF_SYSTEM_SERVICES configurator and verify **Serial Number Service** is selected. All other services, including Secure NVM Read and Secure NVM Write, are disabled. Close the configurator without changing the supplied settings.

No application sNVM page, payload generation, write-enable, verify-only, or data-comparison logic is required.

![Image 03 placeholder: only Serial Number Service enabled](assets/03-service-configuration-placeholder.svg)

*Image 03: Insert the PF_SYSTEM_SERVICES configuration with Serial Number Service checked and all other services unchecked.*

**Step 5. Review the service operation.**

The FSM performs the following operations automatically after START. Users do not need to write these registers manually.

| Order | Register | APB byte offset | Operation |
| --- | --- | --- | --- |
| 1 | SYS_SERV_CMD | `0x04` | Write `0x00`, Serial Number Service |
| 2 | MBX_RCNT | `0x18` | Write `4`, the number of output words |
| 3 | MBX_RADRDESC | `0x20` | Write `0`, mailbox output word offset zero |
| 4 | SYS_SERV_REQ | `0x0C` | Write `1` to request the service |
| 5 | SYS_SERV_USER | `0x30` | Poll read-valid bit 1 and check command-error bit 2 |
| 6 | MBX_RDATA | `0x2C` | Read the next word; repeat orders 5 and 6 four times |
| 7 | SYS_SERV_USER | `0x30` | Wait for busy bit 0 to clear and check bit 2 |
| 8 | SYS_SERV_STAT | `0x08` | Read status bits 15:0; zero indicates success |

Read-valid is checked before **each** word. Waiting for busy to clear before draining the mailbox can deadlock the normal read operation. The service does not require mailbox input data or a software status-clear write.

The first word becomes `dsn[31:0]`, followed by `[63:32]`, `[95:64]`, and `[127:96]`. PASS is asserted only after all four words are received and final service status is zero.

### Verify Constraints and Run the Libero Flow

**Step 6. Verify the board pin assignments and preservation constraints.**

Open **Manage Constraints** and inspect the supplied I/O constraints or I/O Editor:

| Signal | FPGA pin | Board function | Polarity |
| --- | --- | --- | --- |
| START | H23 | SW11 DIP1 | ON = 0, OFF = 1 |
| DONE | F22 | LED4 | Active-high |
| PASS | B26 | LED5 | Active-high |

All three use Bank 6, 1.80 V VCCI, LVCMOS18, and no internal pull resistor. Their locations must remain fixed.

Also confirm that `dsn_debug_preserve.ndc` remains enabled in the synthesis/compile constraint configuration. It preserves all 128 DSN, 16 service-status, and 8 error-code register bits. The project also includes Synplify preservation attributes, but these alone did not prevent subsequent Libero compile optimization from removing unused debug registers.

Do not delete the NDC, remove its association, or promote the DSN bus to package pins. The clock and asynchronous-input timing constraints are already included.

![Image 04 placeholder: pin assignments and enabled preservation constraints](assets/04-constraints-placeholder.svg)

*Image 04: Insert the I/O Editor pin table and, if needed as a second panel, the enabled `dsn_debug_preserve.ndc` constraint association.*

**Step 7. Optionally run the supplied RTL testbench through the GUI.**

In **Stimulus Hierarchy**, select `tb_dsn_reader` and set it as the active stimulus. If it is not listed, import the supplied `tb_dsn_reader.v` as a stimulus/testbench using Libero's import dialog.

Right-click the testbench and select **Simulate Pre-Synth Design > Open Interactively**. In the simulator, use **Run All** rather than stopping at 1,000 ns. Inspect the transcript for the PASS summary.

The recorded Verilog-2001 regression passed 30 scenarios with 11,431 checks and zero errors/warnings. This checks the behavioral model, not the physical FPGA. Simulation is optional when using the supplied verified programming image.

**Step 8. Execute synthesis, compile, place-and-route, and timing verification.**

Use the Libero Design Flow to run **Synthesize**, **Compile**, **Place and Route**, and **Verify Timing**, in that order. Review errors and significant warnings before programming. Where the supplied outputs are already current and passed, rebuilding is not necessary merely to read the DSN.

Confirm that all three I/O locations are fixed, timing is met, and the DSN/diagnostic registers remain preserved. Open the generated reports from Libero to inspect the results.

**Step 9. Generate programming and SmartDebug data.**

Under **Program Design**, run **Generate FPGA Array Data**, **Generate Design Initialization Data**, and **Generate Bitstream**, following any dependencies shown by Libero.

Under **Debug Design**, run **Generate SmartDebug FPGA Array Data**. Programming array `.map` data is not the SmartDebug probe database. Always use debug data that matches the implementation loaded on the board.

Libero adds its automatic initialization ROM client even though this design has no application sNVM client. The programming file therefore includes fabric plus initialization sNVM, not fabric alone.

![Image 05 placeholder: completed Libero flow and timing report](assets/05-flow-results-placeholder.svg)

*Image 05: Insert the completed Design Flow and timing summary. Show synthesis/compile, place-and-route, timing, bitstream, and SmartDebug data status.*

The recorded Libero 2025.1 reference implementation has the following results:

| Check | Reference result |
| --- | --- |
| SmartDesign / DRC | Passed; zero DRC warnings |
| Synthesis, compile, place-and-route | Passed; required pins fixed |
| Setup / hold slack | `+18.740 ns` / `+0.072 ns` |
| Timing coverage | 1,255 setup and hold checks each; zero unconstrained |
| Required active-probe registers | All 152 bits verified in the implemented database |
| Programming image | `dsn_top`, checksum `D9C4` |

These values describe the supplied reference build. A rebuilt image must use its own current reports, checksum, and debug data.

### Program the FPGA and Trigger the Read

**Step 10. Prepare the board and select the correct programming action.**

Connect FlashPro and board power. Set SW11 DIP1 ON so START is low. Verify the selected device and programming image before programming.

Under **Program Design**, use **Select Action** or **Configure Actions and Procedures** to choose **PROGRAM**. The flow node may currently display **Run DEVICE_INFO Action**; that read-only action does not load a new FPGA image.

After the required authorization and implementation checks, run PROGRAM and confirm it passes. If the correct design is already loaded, do not reprogram merely to retrieve its serial number; use DEVICE_INFO and SmartDebug readback instead.

**Step 11. Trigger the DSN read and check the LEDs.**

Wait for device initialization, then move DIP1 from ON to OFF. This creates a rising START edge.

| DONE | PASS | Meaning |
| --- | --- | --- |
| 0 | 0 | Idle or operation in progress |
| 1 | 0 | Operation failed; inspect diagnostics |
| 1 | 1 | Four words captured and service status is zero |

To repeat the read, return DIP1 to ON, allow synchronization, and move it to OFF again. Holding START high does not retrigger.

![Image 07 placeholder: physical DONE and PASS LEDs](assets/07-board-leds-placeholder.svg)

*Image 07: Insert a genuine board photograph showing LED4/DONE and LED5/PASS illuminated and identifying SW11 DIP1. Do not substitute a software diagram for physical LED observation.*

### Read the Complete DSN in SmartDebug

**Step 12. Open SmartDebug through Libero.**

Under **Debug Design**, right-click **SmartDebug Design** and choose **Open Interactively**. Select the correct FlashPro programmer and FPGA, click **Debug FPGA Array**, and open **Active Probes**.

If another programming/debug application owns the programmer, finish its operation and release the connection before opening SmartDebug. Do not interrupt an active programming operation.

**Step 13. Add all DSN bits and diagnostics.**

Expand `dsn_reader_0` or filter Netlist View with `*dsn*`. Add every bit of the 128-bit register, not the APB data bus. In the reference build, probe names run from:

```text
dsn[0]:dsn_reader_0/dsn_1[0]:Q
...
dsn[127]:dsn_reader_0/dsn_1[127]:Q
```

Form a bus with bit 127 as the most significant displayed bit and bit 0 as the least significant. Select **Hexadecimal** radix. Alternatively, create W0 = `[31:0]`, W1 = `[63:32]`, W2 = `[95:64]`, and W3 = `[127:96]`.

Add `service_status[15:0]` and `error_code[7:0]` for diagnostics. These reference probes have noninverted `Q` polarity; do not invert their values. Recheck names and polarity after implementation changes.

**Step 14. Expand the Read Value column and read the completed result.**

Trigger the read as in Step 11 and wait for DONE/PASS. Drag the **Read Value** column boundary until all **32 hexadecimal digits** are visible. Click **Read Active Probes** again.

Confirm that the bus is 128 bits, hexadecimal display is selected, and service-status/error-code are zero. Keep START unchanged during capture. Do not use write-probe controls to overwrite the identity registers.

Active Probes do not provide an atomic 128-bit snapshot. Reading the latched, stable DSN after completion makes sequential group reads coherent, provided no new START, reset, or programming occurs between them.

![Image 06 placeholder: full SmartDebug DSN and zero diagnostics](assets/06-smartdebug-result-placeholder.svg)

*Image 06: Insert a genuine Active Probes screenshot showing `dsn[127:0]`, DFF type if displayed, 128-bit width, hexadecimal radix, the complete 32-digit Read Value, and zero service-status/error-code. Widen the column before capturing the image.*

### Independently Verify the Device Serial Number

**Step 15. Retrieve the full device-reported DSN.**

The reference **View Device Status** report shows IDCODE, design information, certificate information, and programming details, but does **not** show the full DSN. IDCODE `5F8131CF` is a 32-bit device-type identifier, not the unique 128-bit serial number.

Close or release the SmartDebug connection. In Libero, select the read-only **DEVICE_INFO** action under Program Design and run it. Search the Log window for `DSN` or `EXPORT DSN[128]`. Do not select PROGRAM or ERASE for this read-only check.

![Image 08 placeholder: DEVICE_INFO DSN output](assets/08-device-info-placeholder.svg)

*Image 08: Insert the DEVICE_INFO log showing the complete `EXPORT DSN[128]` value. An optional companion image can show DEVICE_INFO selected in the action dialog. Keep the DSN and design/checksum visible; redact unrelated sensitive information.*

**Step 16. Compare the complete values and record the result.**

The supplied hardware capture and the independent reference DEVICE_INFO log contain the following matching value:

```text
SmartDebug capture supplied by the user:
8B01E9F71A6E5FA0730165F3CA5B8B8F

Independent DEVICE_INFO log, EXPORT DSN[128]:
8B01E9F71A6E5FA0730165F3CA5B8B8F
```

The comparison is an **exact match**, ignoring hexadecimal letter case. No byte reversal is needed for this reference result. The corresponding words are:

| Word | Register bits | Reference value |
| --- | --- | --- |
| W3 | `[127:96]` | `8B01E9F7` |
| W2 | `[95:64]` | `1A6E5FA0` |
| W1 | `[63:32]` | `730165F3` |
| W0 | `[31:0]` | `CA5B8B8F` |

This is a device-specific example, not a value that another board should return. Each device has its own DSN.

The complete vector display is W3-W2-W1-W0. If a different reporting tool prints the increasing-address byte stream, the reference value in reversed byte order would be `8F8B5BCAF3650173A05F6E1AF7E9018B`. Do not apply this reversal when the original values already match, and do not reverse individual bits.

### Reference Evidence and Completion Criteria

| Check | Evidence/status |
| --- | --- |
| FPGA programming | Reference PROGRAM log records `PROGRAM PASSED`, design `dsn_top`, checksum `D9C4`, Libero 2025.1 |
| 128-bit register preservation | All 128 DSN bits plus 24 diagnostic bits verified in the implemented active-probe database |
| DSN capture | Complete 32-digit SmartDebug value supplied by the user |
| Independent DSN comparison | Exact match with `EXPORT DSN[128]` in the reference DEVICE_INFO log |
| Device certificate | Reported valid in the user's View Device Status report |
| Physical DONE/PASS LEDs and zero diagnostics | Confirm manually and insert the requested evidence images |

The DSN agreement is confirmed from the supplied capture and independently inspected device log. Do not describe an automated fresh capture, zero diagnostic readback, or physical LED observation as completed unless that evidence has actually been obtained.

**Device Integrity Status note:** The reference DEVICE_INFO log also reports `Device Integrity Status: FAIL`. According to the PolarFire Family FPGA Security User Guide, this check concerns factory-pristine integrity bits, which are invalidated by events including loading a bitstream in Program mode. It is separate from DSN agreement, certificate validation, and fabric-content digest verification. Retain this result; do not label it a security PASS or attempt security/fuse changes or zeroization to clear it.

### Troubleshooting

| Symptom | Action/check |
| --- | --- |
| Missing source files after extraction | Use a complete, portable project ZIP; check that sources and constraints are inside the extracted project |
| DSN register missing from Active Probes | Matching debug data, preservation NDC enabled before compile, correct instance names, and debug security permissions |
| Value is truncated | Widen Read Value, then click Read Active Probes again |
| DSN is zero before START | Trigger a read and require DONE/PASS before interpreting the result |
| DONE is high and PASS is low | Inspect service-status/error-code; do not accept a partial DSN |
| START does not retrigger | Return DIP1 to ON before OFF; a held-high signal is not a new rising edge |
| Device Status value is only eight hex digits | It may be IDCODE; obtain the full `DSN[128]` using DEVICE_INFO |
| DSNs differ | Same device, all 32 digits, leading zeroes, bus order, byte order, mapped polarity, and stale capture data |
| Programmer cannot be opened | Release another application's connection after its current operation completes |

Application error codes are `0x01` for service failure, `0x04` for polling timeout, `0x05` for command-interface error, `0x06` for APB error, `0x07` for incomplete payload, and `0x09` for APB wait-state timeout. A stalled APB transaction remains stable until PREADY or reset; reset/recovery may be required.

The switch is synchronized but not debounced. `busy` and `fail` exist in RTL but are not preserved in this final active-probe map; use the preserved status/error registers and physical DONE/PASS indicators. The DSN is an identifier, not a secret or authentication credential.

**Is a DIP switch required?** Not by the Serial Number Service itself. This supplied project retains DIP1 for repeatable manual reads. An automatic-start variant is not included.

### References

- [PolarFire System Services SgCore User Guide, DS50003177D](https://ww1.microchip.com/downloads/aemDocuments/documents/FPGA/swdocs/libero/PolarFire-System-Services-SgCore-User-Guide_2025_2.pdf): Serial Number Service, mailbox flow, and register definitions. The documented interface was checked against the implemented PF_SYSTEM_SERVICES 3.0.103 design.
- [SmartDebug User Guide, DS50003094Q](https://ww1.microchip.com/downloads/aemDocuments/documents/FPGA/swdocs/libero/smartdebug_ug_2025_2.pdf): Active Probes and bus/group ordering.
- [Libero Design Flow User Guide, DS00003754R](https://ww1.microchip.com/downloads/aemdocuments/documents/FPGA/swdocs/libero/libero_ecf_ug_2025_2.pdf): programming actions and SmartDebug data generation.
- [PolarFire Family FPGA Security User Guide, Device Integrity Protection](https://onlinedocs.microchip.com/oxy/GUID-DF33D7C4-5604-4C6B-92AF-8C864323C016-en-US-16/GUID-49DE8374-E938-442A-9108-466DFE87FC52.html): factory-pristine integrity bits and invalidation events.

## Manual Image and Publication Checklist

Replace the labelled placeholders with genuine screenshots or photographs. They are intentionally not simulated application results.

| Image | What to insert | Essential visible details |
| --- | --- | --- |
| 01 | Opened Libero project | `dsn_top`, MPF300TS-FCG1152I, project name |
| 02 | SmartDesign | Entire DSN path, clock/reset, START/DONE/PASS |
| 03 | Service configurator | Only Serial Number Service checked |
| 04 | I/O/constraint view | H23/F22/B26, LVCMOS18, preservation NDC enabled |
| 05 | Completed flow/timing report | Implementation/debug generation status, timing result |
| 06 | SmartDebug Active Probes | DFF/128-bit DSN, Hex, full 32-digit Read Value, zero diagnostics |
| 07 | Physical board photograph | DONE/PASS LEDs illuminated, SW11 DIP1 identified |
| 08 | DEVICE_INFO output | Full independent DSN; optional action-selection companion image |

Before publication, confirm the project-download link and test the required GUI
flow on the target installation. The archive includes HDL, SmartDesign/IP files,
constraints, programming data, and matching debug data; the reader does not need
to run author-side automation. Preserve the documented relocation/cache warning.

The project owner confirmed vendor-IP redistribution approval. Retain vendor
copyright/licensing notices and do not describe that approval as a broader
open-source license or proof of fully portable cached implementation state.

Assign the Article Number and Article URL through the publisher. Review device identifiers and private paths before public publication. Libero 2025.2 migration can be documented separately later; it is not a prerequisite for this article.
