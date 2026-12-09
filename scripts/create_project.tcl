# Fresh Serial Number Service project. Run with Libero SoC 2025.2:
# libero SCRIPT:scripts/create_project.tcl LOGFILE:logs/create_2025_2.log
# Only the process-local DSN_ALLOW_2025_1=1 enables the labeled fallback.
# DSN_BUILD_STAGE=create (default), synth, layout, timing, or full.
if {[llength [info commands sd_instantiate_component]]} {
    error "Run create_project.tcl in a fresh Libero batch session, not an open project."
}
set project_root [file normalize [file join [file dirname [info script]] ..]]
set release [get_libero_release]
set version [get_libero_version]
set fallback 0
if {![string match "2025.2*" $release]} {
    if {[string match "2025.1*" $release] && [info exists ::env(DSN_ALLOW_2025_1)] && $::env(DSN_ALLOW_2025_1) eq "1"} {
        set fallback 1
        puts "WARNING: Explicit Libero 2025.1 compatibility build; not a 2025.2 build."
    } else {
        error "Required Libero SoC 2025.2; found $release ($version). No project created."
    }
}
set project_dir [file join $project_root [expr {$fallback ? "libero_2025_1" : "libero"}]]
set project_file [file join $project_dir PolarFire_DSN_Reader.prjx]
set stage create
if {[info exists ::env(DSN_BUILD_STAGE)]} {set stage $::env(DSN_BUILD_STAGE)}
if {$stage ni {create synth layout timing full}} {error "Invalid DSN_BUILD_STAGE: $stage"}
foreach source {hdl/dsn_reader.v hdl/snvm_apb3_master.v hdl/start_sync.v constraint/io/dsn300.pdc constraint/dsn_io.sdc} {
    if {![file exists [file join $project_root $source]]} {error "Missing input: $source"}
}
if {[file exists $project_file]} {error "Refusing to replace existing project: $project_file. Use run_flow.tcl."}
puts "DSN_TOOL_VERSION $version"
puts "DSN_PROJECT $project_file"
new_project -location $project_dir -name {PolarFire_DSN_Reader} \
    -hdl {VERILOG} -family {PolarFire} -die {MPF300TS} -package {FCG1152} \
    -speed {STD} -die_voltage {1.0} -part_range {IND} \
    -use_relative_path 0 -adv_options {IO_DEFT_STD:LVCMOS 1.8V} \
    -adv_options {RESTRICTPROBEPINS:1} -adv_options {RESTRICTSPIPINS:0} \
    -adv_options {SYSTEM_CONTROLLER_SUSPEND_MODE:0} \
    -adv_options {TEMPR:IND} -adv_options {VOLTR:IND}
foreach source {dsn_reader.v snvm_apb3_master.v start_sync.v} {
    create_links -hdl_source [file join $project_root hdl $source]
}
build_design_hierarchy
create_hdl_core -file [file join $project_root hdl dsn_reader.v] -module {dsn_reader}
hdl_core_add_bif -hdl_core_name {dsn_reader} -bif_definition {APB:AMBA:AMBA3:master} -bif_name {APBMaster}
foreach {signal port} {PADDR APBS_PADDR PSELx APBS_PSEL PENABLE APBS_PENABLE PWRITE APBS_PWRITE PWDATA APBS_PWDATA PRDATA APBS_PRDATA PREADY APBS_PREADY PSLVERR APBS_PSLVERR} {
    hdl_core_assign_bif_signal -hdl_core_name {dsn_reader} -bif_name {APBMaster} -bif_signal_name $signal -core_signal_name $port
}
create_hdl_core -file [file join $project_root hdl start_sync.v] -module {start_sync}

# Explicit versions shared by the 2025.2-origin clock/reset configuration.
# Each core is generated afresh from the installed Catalog, never copied.
create_and_configure_core -core_vlnv {Actel:SgCore:PF_OSC:1.0.102} -component_name {PF_OSC_C0} -params {RCOSC_2MHZ_CLK_DIV_EN:false RCOSC_2MHZ_GL_EN:false RCOSC_2MHZ_NGMUX_EN:false RCOSC_160MHZ_CLK_DIV_EN:true RCOSC_160MHZ_GL_EN:false RCOSC_160MHZ_NGMUX_EN:false}
create_and_configure_core -core_vlnv {Actel:SgCore:PF_CLK_DIV:1.0.103} -component_name {PF_CLK_DIV_C0} -params {DIVIDER:4 ENABLE_BIT_SLIP:false ENABLE_SRESET:false}
create_and_configure_core -core_vlnv {Actel:SgCore:PF_INIT_MONITOR:2.0.308} -component_name {PF_INIT_MONITOR_C0} -params {DEVICE_INIT_DONE_SIMULATION_DELAY:12 FABRIC_POR_N_SIMULATION_DELAY:1 LATCH_SC_OUTPUTS:false}
create_and_configure_core -core_vlnv {Actel:DirectCore:CORERESET_PF:2.2.107} -component_name {CORERESET_PF_C0} -params {FAMILY:26}
set apb_params {APB_DWIDTH:32 MADDR_BITS:32 IADDR_OPTION:0 UPR_NIBBLE_POSN:6 APBSLOT0ENABLE:true}
for {set slot 1} {$slot < 16} {incr slot} {lappend apb_params "APBSLOT${slot}ENABLE:false"}
for {set slot 0} {$slot < 16} {incr slot} {lappend apb_params "SC_${slot}:false"}
create_and_configure_core -core_vlnv {Actel:DirectCore:CoreAPB3:4.2.100} -component_name {CoreAPB3_C0} -params $apb_params
# Serial Number Service is the sole enabled service. No user sNVM clients.
create_and_configure_core -core_vlnv {Actel:SgCore:PF_SYSTEM_SERVICES:3.0.103} -component_name {PF_SYSTEM_SERVICES_C0} -params {AUTHBITSTREAM:false AUTHIAPIMG:false DCSERVICE:false DIGESTCHECK:false DIGSIGSERVICE:false DVSERVICE:false FFSERVICE:false IAPAUTOUPD:false IAPSERVICE:false NONCESERVICE:false OSC_2MHZ_ON:false PUFEMSERVICE:false QUERYSECSERVICE:false RDDEBUGINFO:false RDDIGEST:false RDENVMPARAMETERS:false SECNVMRD:false SECNVMWR:false SNSERVICE:true UCSERVICE:false}
create_smartdesign -sd_name {dsn_top}
foreach core {PF_OSC_C0 PF_CLK_DIV_C0 PF_INIT_MONITOR_C0 CORERESET_PF_C0 CoreAPB3_C0 PF_SYSTEM_SERVICES_C0} {
    sd_instantiate_component -sd_name {dsn_top} -component_name $core -instance_name ${core}_0
}
sd_instantiate_hdl_core -sd_name {dsn_top} -hdl_core_name {dsn_reader} -instance_name {dsn_reader_0}
sd_instantiate_hdl_core -sd_name {dsn_top} -hdl_core_name {start_sync} -instance_name {start_sync_0}
sd_connect_pin_to_port -sd_name {dsn_top} -pin_name {start_sync_0:start_in} -port_name {start}
sd_connect_pin_to_port -sd_name {dsn_top} -pin_name {dsn_reader_0:done} -port_name {done}
sd_connect_pin_to_port -sd_name {dsn_top} -pin_name {dsn_reader_0:pass} -port_name {pass}
sd_connect_pins -sd_name {dsn_top} -pin_names {PF_OSC_C0_0:RCOSC_160MHZ_CLK_DIV PF_CLK_DIV_C0_0:CLK_IN}
sd_connect_pins -sd_name {dsn_top} -pin_names {PF_CLK_DIV_C0_0:CLK_OUT CORERESET_PF_C0_0:CLK PF_SYSTEM_SERVICES_C0_0:CLK dsn_reader_0:clk start_sync_0:clk}
# Direct POR assertion plus CoreReset's synchronized 16-cycle release.
sd_connect_pins -sd_name {dsn_top} -pin_names {PF_INIT_MONITOR_C0_0:FABRIC_POR_N CORERESET_PF_C0_0:FPGA_POR_N CORERESET_PF_C0_0:EXT_RST_N}
sd_connect_pins -sd_name {dsn_top} -pin_names {PF_INIT_MONITOR_C0_0:DEVICE_INIT_DONE CORERESET_PF_C0_0:INIT_DONE}
foreach pin {BANK_x_VDDI_STATUS BANK_y_VDDI_STATUS PLL_LOCK} {
    sd_connect_pins_to_constant -sd_name {dsn_top} -pin_names CORERESET_PF_C0_0:$pin -value {VCC}
}
foreach pin {SS_BUSY FF_US_RESTORE} {
    sd_connect_pins_to_constant -sd_name {dsn_top} -pin_names CORERESET_PF_C0_0:$pin -value {GND}
}
sd_connect_pins -sd_name {dsn_top} -pin_names {CORERESET_PF_C0_0:FABRIC_RESET_N PF_SYSTEM_SERVICES_C0_0:RESETN dsn_reader_0:resetn start_sync_0:resetn}
sd_connect_pins -sd_name {dsn_top} -pin_names {start_sync_0:start_out dsn_reader_0:start}
sd_connect_pins -sd_name {dsn_top} -pin_names {dsn_reader_0:APBMaster CoreAPB3_C0_0:APB3mmaster}
sd_connect_pins -sd_name {dsn_top} -pin_names {CoreAPB3_C0_0:APBmslave0 PF_SYSTEM_SERVICES_C0_0:APBSlave}
foreach pin {dsn_reader_0:busy dsn_reader_0:fail dsn_reader_0:dsn dsn_reader_0:service_status dsn_reader_0:error_code CORERESET_PF_C0_0:PLL_POWERDOWN_B PF_SYSTEM_SERVICES_C0_0:USR_CMD_ERROR PF_SYSTEM_SERVICES_C0_0:USR_BUSY PF_SYSTEM_SERVICES_C0_0:SS_BUSY PF_SYSTEM_SERVICES_C0_0:USR_RDVLD PF_SYSTEM_SERVICES_C0_0:SYSSERV_INIT_REQ PF_INIT_MONITOR_C0_0:PCIE_INIT_DONE PF_INIT_MONITOR_C0_0:USRAM_INIT_DONE PF_INIT_MONITOR_C0_0:SRAM_INIT_DONE PF_INIT_MONITOR_C0_0:XCVR_INIT_DONE PF_INIT_MONITOR_C0_0:USRAM_INIT_FROM_SNVM_DONE PF_INIT_MONITOR_C0_0:USRAM_INIT_FROM_UPROM_DONE PF_INIT_MONITOR_C0_0:USRAM_INIT_FROM_SPI_DONE PF_INIT_MONITOR_C0_0:SRAM_INIT_FROM_SNVM_DONE PF_INIT_MONITOR_C0_0:SRAM_INIT_FROM_UPROM_DONE PF_INIT_MONITOR_C0_0:SRAM_INIT_FROM_SPI_DONE PF_INIT_MONITOR_C0_0:AUTOCALIB_DONE} {
    sd_mark_pins_unused -sd_name {dsn_top} -pin_names $pin
}
foreach bank {0 1 2 4 5 6 7} {
    sd_mark_pins_unused -sd_name {dsn_top} -pin_names PF_INIT_MONITOR_C0_0:BANK_${bank}_CALIB_STATUS
}
save_smartdesign -sd_name {dsn_top}
generate_component -component_name {dsn_top}
build_design_hierarchy
set_root -module {dsn_top::work}
create_links -io_pdc [file join $project_root constraint io dsn300.pdc]
organize_tool_files -tool {PLACEROUTE} -file [file join $project_root constraint io dsn300.pdc] -module {dsn_top::work} -input_type {constraint}
derive_constraints_sdc
set derived_sdc [file join $project_dir constraint dsn_top_derived_constraints.sdc]
create_links -sdc [file join $project_root constraint dsn_io.sdc]
foreach tool {SYNTHESIZE VERIFYTIMING} {
    organize_tool_files -tool $tool -file $derived_sdc -file [file join $project_root constraint dsn_io.sdc] -module {dsn_top::work} -input_type {constraint}
}
organize_tool_files -tool {PLACEROUTE} -file $derived_sdc -file [file join $project_root constraint dsn_io.sdc] -file [file join $project_root constraint io dsn300.pdc] -module {dsn_top::work} -input_type {constraint}
source [file join $project_root scripts build_steps.tcl]
dsn_configure_debug_preservation $project_root $project_dir
save_project
puts "DSN_CREATE_COMPLETE $project_file"
if {$stage ne "create"} {
    dsn_build_steps $project_root $project_dir $stage
}
