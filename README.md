# PolarFire DSN Reader

Read a PolarFire FPGA's unique **128-bit Device Serial Number (DSN)** entirely
in FPGA fabric, then inspect the captured value using **SmartDebug Active
Probes**. No processor, Mi-V, MSS, HSS, SoftConsole application, or UART is
required. The DSN bus is internal; it does not consume 128 package pins.

**Tested target:** MPF300TS-FCG1152I evaluation board, Libero SoC **2025.1.0.14**.
The original sNVM demonstration remains a separate project.

## Getting Started

- [Download the full Libero 2025.1 project ZIP](https://github.com/adityagoswami-FPGA/polarfire-dsn-reader/raw/refs/heads/main/docs/kb/downloads/PolarFire_DSN_Reader_Libero_2025_1.zip)
- [Download the original working-project archive (.7z)](https://github.com/adityagoswami-FPGA/polarfire-dsn-reader/raw/refs/heads/main/PolarFire_DSN_Reader.7z)
- [GUI-only KB article](docs/kb/PolarFire_DSN_Reader_KB.md)
- [KB article PDF](docs/kb/PolarFire_DSN_Reader_KB.pdf)
- [KB article HTML](docs/kb/PolarFire_DSN_Reader_KB.html)

This repository includes the full working project, vendor IP, generated
implementation/programming/debug data, reports, screenshots, testbench, source,
and project archives. The project owner confirmed applicable redistribution
approval. Vendor copyright notices and licensing terms remain in force; no
broader license or ownership of vendor IP is asserted.

For GUI use, extract the dedicated project ZIP and open
`PolarFire_DSN_Reader/PolarFire_DSN_Reader.prjx`. The original working copy is
also included at `libero_2025_1/PolarFire_DSN_Reader.prjx`.

**Relocation caveat:** The dedicated ZIP was opened from an independent
extraction and all 60 registered files resolved. Its D9C4 programming data and
all 152 active-probe bits were retained. However, cached tool stages report
settings/input changes, and six generated metadata/data files retain machine
paths. Run the necessary GUI flow after relocation; do not interpret the archive
as a validated all-green cached build on every computer. See the
[archive audit manifest](docs/kb/downloads/PolarFire_DSN_Reader_Libero_2025_1.manifest.json).
Portability of the original `.7z` archive has not been independently established.

### Reconstruct from Source

This is optional developer automation, not a requirement for GUI users. To
recreate the design in a clean source-only directory, use a fresh Libero 2025.1
batch session with the required IP available in the licensed Catalog:

```powershell
$repo = (Get-Location).Path
$env:DSN_ALLOW_2025_1 = "1"
$env:DSN_BUILD_STAGE = "full"
& "C:\Microchip\Libero_SoC_2025.1\Libero_SoC\Designer\bin\libero.exe" "SCRIPT:$repo\scripts\create_project.tcl"
```

Adjust the executable path to the installed version. This generates a separate
`libero_2025_1/PolarFire_DSN_Reader.prjx` from the installed Catalog. The creator
refuses to overwrite an existing project, including the working project shipped
in this repository. For subsequent builds in its original directory, use
`scripts/run_flow.tcl` in a fresh batch session with the same 2025.1 opt-in.
No script programs the physical FPGA.

### GUI Workflow

Use the included full GUI project or the dedicated project ZIP:

1. Extract the dedicated full-project ZIP to a writable local directory, or
   locate the included working project. Prefer the dedicated ZIP after relocation.
2. In Libero SoC 2025.1, select **File > Open Project** and open the included
   `PolarFire_DSN_Reader.prjx`. Confirm root `dsn_top` and the correct device.
3. Check the supplied I/O, timing, and `dsn_debug_preserve.ndc` constraints.
   Do not remove the register-preservation NDC.
4. Use the GUI Design Flow to run synthesis, compile, place-and-route, timing,
   bitstream generation, and SmartDebug FPGA Array Data generation as needed.
5. With board power and FlashPro connected, program the correct image only
   after the required authorization. Do not reprogram an already-correct
   image merely to retrieve its DSN.
6. Keep SW11 DIP1 **ON** during initialization, then toggle **ON to OFF**.
   DONE and PASS should both assert after a successful read.
7. Open **Debug Design > SmartDebug Design > Open Interactively**, then
   **Debug FPGA Array > Active Probes**, and follow the capture procedure below.

Programming uses fabric plus Libero's automatic initialization sNVM ROM client.
There are no application sNVM clients and no sNVM master-key initialization.
Libero 2025.2 migration is optional future work, not a prerequisite for this demo.

## Architecture

```mermaid
flowchart LR
    DIP["SW11 DIP1 / START"] --> SYNC["Two-stage synchronizer"]
    SYNC --> FSM["DSN reader FSM"]
    FSM <--> APB["APB3 initiator + watchdog"]
    APB <--> BUS["CoreAPB3 / slot 0"]
    BUS <--> SS["PF_SYSTEM_SERVICES / Serial Number Service"]
    SS <--> SC["Built-in System Controller"]
    FSM --> DSN["Preserved dsn[127:0]"]
    DSN --> DBG["SmartDebug Active Probes"]
    FSM --> LED["DONE / PASS LEDs"]
    CLK["RC160 oscillator / divide by 4"] --> FSM
    RST["Initialization monitor / CoreReset"] --> FSM
```

The nominal fabric clock is 40 MHz. Initialization-aware reset asserts
asynchronously and releases through the reset controller's synchronizing
pipeline. START is synchronized with two flip-flops and detected on a rising edge.

## Source Layout

| Path | Purpose |
| --- | --- |
| `hdl/dsn_reader.v` | Service FSM, four-word assembly, status and error reporting |
| `hdl/snvm_apb3_master.v` | Reused generic APB3 initiator, extended with a wait-state watchdog |
| `hdl/start_sync.v` | Two-stage START synchronizer |
| `constraint/io/dsn300.pdc` | Board I/O and Bank 6 voltage assignments |
| `constraint/dsn_io.sdc` | Asynchronous START and nonsynchronous LED timing exceptions |
| `stimulus/tb_dsn_reader.v` | Self-checking Verilog-2001 regression |
| `simulation/` | Optional developer simulation wrapper and simulator commands |
| `scripts/` | Optional project creation, implementation, and offline audit automation |
| `docs/kb/` | GUI article, PDF/HTML copies, and manual screenshot placeholders |
| `libero_2025_1/` | Full original working Libero project, vendor IP, and generated outputs |
| `component/` | Custom HDL+ component interface metadata |
| `logs/` | Recorded build, programming/debug audit, and implementation evidence |
| `docs/kb/downloads/` | Dedicated GUI project ZIP and its audit manifest |
| `PolarFire_DSN_Reader.7z` | Original project archive supplied by the project owner |

Despite its legacy name, `snvm_apb3_master` contains generic APB logic, not an
sNVM application. The reader exposes `dsn`, `busy`, `done`, `pass`, `fail`,
`service_status`, and `error_code`; only START, DONE, and PASS are physical ports.

## Service Sequence

Only Serial Number Service is enabled in PF_SYSTEM_SERVICES 3.0.103. CoreAPB3
uses a 32-bit interface with slave slot 0 enabled.

| Order | Register | Byte offset | Operation |
| --- | --- | --- | --- |
| 1 | SYS_SERV_CMD | `0x04` | Write `0x00`, Serial Number Service |
| 2 | MBX_RCNT | `0x18` | Write `4`, the output word count |
| 3 | MBX_RADRDESC | `0x20` | Write `0`, mailbox word offset zero |
| 4 | SYS_SERV_REQ | `0x0C` | Write `1` to request the service |
| 5 | SYS_SERV_USER | `0x30` | Poll read-valid bit 1; check command-error bit 2 |
| 6 | MBX_RDATA | `0x2C` | Read a word; repeat orders 5 and 6 four times |
| 7 | SYS_SERV_USER | `0x30` | Wait for busy bit 0 to clear; check bit 2 |
| 8 | SYS_SERV_STAT | `0x08` | Read low 16 status bits; zero means success |

Poll read-valid before **every** mailbox read. Waiting for busy to clear before
draining the mailbox can deadlock the normal read path. The documented read-only
flow permits skipping input count/descriptor/data writes and needs no software
status-clear write.

W0 is stored in `dsn[31:0]`, W1 in `[63:32]`, W2 in `[95:64]`, and W3 in
`[127:96]`. The whole-vector hexadecimal display is **W3-W2-W1-W0**.

## Board Pins

| Signal | Pin | Board function | Polarity |
| --- | --- | --- | --- |
| START | H23 | SW11 DIP1 | ON = 0, OFF = 1 |
| DONE | F22 | LED4 | Active-high |
| PASS | B26 | LED5 | Active-high |

All three use Bank 6, VCCI 1.80 V, LVCMOS18, and no internal pull resistor.
Check another board's schematic before reusing these assignments.

Results remain latched until another accepted START or reset. A held-high START
does not retrigger; edges during an active operation are ignored. DONE/PASS
`0/0` means idle/in progress, `1/0` failure, and `1/1` successful completion.

## SmartDebug and Preservation

Synplify `syn_preserve`, `syn_keep`, `syn_noprune`, and `syn_hier="hard"` are
used, but attributes alone did not prevent Libero compile from pruning unused
debug outputs. The full project therefore also includes a **152-entry backend
preservation NDC** covering 128 DSN, 16 service-status, and 8 error-code bits.
Keep its synthesis/compile association enabled.

The implemented probe database was audited: every required bit has an active
probe, a physical address, and noninverted `Q` polarity. Exported Verilog names
alone are not evidence of physical register retention.

1. Open the matching implementation in SmartDebug and select **Active Probes**.
2. Add `dsn[0]:dsn_reader_0/dsn_1[0]:Q` through
   `dsn[127]:dsn_reader_0/dsn_1[127]:Q`, or the equivalent names in your rebuild.
3. Form a 128-bit group with bit 127 most significant; select Hexadecimal radix.
4. Add the 16 service-status and 8 error-code probes.
5. Trigger START, wait for DONE/PASS, widen **Read Value** to display all
   **32 hexadecimal digits**, and click **Read Active Probes** again.
6. Keep START/reset unchanged while capturing. Active-probe group reads are
   asynchronous, so read the stable completed register rather than an active update.

Do not invert this reference build's `Q` probes or use write-probe controls to
overwrite the identity. `busy`/`fail` exist in RTL but are optimized out of the
final active-probe map. FHB insertion and reserved live-probe pins are unnecessary.

For an independent reference, run the read-only **DEVICE_INFO** action and
locate `EXPORT DSN[128]`. A 32-bit JTAG IDCODE is not the DSN. Compare all 32 hex
digits, preserving leading zeroes and accounting for the reporting tool's byte
order. The supplied reference capture matched DEVICE_INFO directly; no byte
reversal was required. Each physical FPGA has its own identifier.

## Recorded Validation

| Check | Result |
| --- | --- |
| Verilog-2001 simulation | 30/30 scenarios, 11,431 checks; zero errors/warnings |
| Negative control | Deliberate response corruption correctly returned failure |
| SmartDesign / DRC | Passed; zero DRC warnings |
| Synthesis / compile / place-and-route | Passed; required pins fixed |
| Setup / hold slack | `+18.740 ns` / `+0.072 ns` |
| Timing coverage | 1,255 checks each; zero unconstrained |
| Resources | 648 LUTs, 506 DFFs, 684 logic elements |
| Preserved debug registers | All 152 bits verified in the implemented database |
| Programming image | `dsn_top`, checksum `D9C4`; recorded PROGRAM passed |
| DSN comparison | User-supplied 128-bit capture matched the independent DEVICE_INFO log |
| Physical LED and fresh screenshot evidence | Manual confirmation/placeholders remain |

These results refer to the Libero 2025.1 reference build. A rebuild must use its
own current reports, checksum, programming file, and matching debug database.
The behavioral testbench is not a silicon System Controller model.

The public-source snapshot was also tested from an isolated directory without
the author's private `modelsim.ini`: all 30 scenarios passed, with the wrapper
creating its local simulator configuration automatically.

The reference DEVICE_INFO report also contains **Device Integrity Status: FAIL**.
This checks factory-pristine integrity bits, invalidated by events including
programming, and is separate from DSN agreement or fabric digest verification.
It is not presented as a security PASS. Do not change fuses/security settings or
perform zeroization merely to clear this report.

## Optional Developer Validation

RTL developers can run the self-checking regression from a repository checkout:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\simulation\run_simulation.ps1"
```

Use `-SimulatorPath` to select another supported ModelSim installation. The
wrapper creates a project-local simulator configuration when absent and returns
nonzero if the regression fails.

The original creation/build scripts retain a strict 2025.2 default. To use their
**tested 2025.1 path**, explicitly set process-local `DSN_ALLOW_2025_1=1` and
select the installed 2025.1 executable. This does not change licensing or turn
a 2025.1 result into a 2025.2 result. Use a fresh Libero batch session, not an
already-open user project. `create_project.tcl` refuses to overwrite an existing
generated project; `run_flow.tcl` rebuilds that separate project.

## Limitations and Distribution

- START is synchronized but not mechanically debounced.
- The service timeout is a poll count, not an exact wall-clock deadline.
- On an APB wait-state timeout, the initiator reports failure but holds ACCESS
  stable until PREADY or reset; no protocol-invalid cancellation is performed.
- Mapped instance names and database schema can change with tool versions;
  reverify all required probe bits after changes.
- The DSN is an identifier, not a secret or authentication credential.
- Programming changes the loaded FPGA design and initialization sNVM; preserve
  other projects and obtain the required authorization before programming.
- The project owner approved full-project redistribution. Vendor IP, archives,
  reports, and generated data are included with their existing vendor notices.
- Credentials, private keys, and license activation material remain excluded.
- The original working project and reports can contain machine paths and
  device/programmer identifiers; the dedicated archive has its own audit caveats.
- Use a licensed Libero installation and comply with the bundled vendor terms.
  This repository is not an official Microchip reference design.

## References

- [PolarFire System Services SgCore User Guide](https://ww1.microchip.com/downloads/aemDocuments/documents/FPGA/swdocs/libero/PolarFire-System-Services-SgCore-User-Guide_2025_2.pdf)
- [SmartDebug User Guide](https://ww1.microchip.com/downloads/aemDocuments/documents/FPGA/swdocs/libero/smartdebug_ug_2025_2.pdf)
- [Libero Design Flow User Guide](https://ww1.microchip.com/downloads/aemdocuments/documents/FPGA/swdocs/libero/libero_ecf_ug_2025_2.pdf)
- [PolarFire Device Integrity Protection](https://onlinedocs.microchip.com/oxy/GUID-DF33D7C4-5604-4C6B-92AF-8C864323C016-en-US-16/GUID-49DE8374-E938-442A-9108-466DFE87FC52.html)
