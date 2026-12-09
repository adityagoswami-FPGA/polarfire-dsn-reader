set_device -family {PolarFire} -die {MPF300TS} -speed {STD} -range {IND}
read_verilog -mode system_verilog {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\component\work\CORERESET_PF_C0\CORERESET_PF_C0_0\core\corereset_pf.v}
read_verilog -mode system_verilog {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\component\work\CORERESET_PF_C0\CORERESET_PF_C0.v}
read_verilog -mode system_verilog -lib COREAPB3_LIB {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\component\Actel\DirectCore\CoreAPB3\4.2.100\rtl\vlog\core\coreapb3_muxptob3.v}
read_verilog -mode system_verilog -lib COREAPB3_LIB {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\component\Actel\DirectCore\CoreAPB3\4.2.100\rtl\vlog\core\coreapb3_iaddr_reg.v}
read_verilog -mode system_verilog -lib COREAPB3_LIB {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\component\Actel\DirectCore\CoreAPB3\4.2.100\rtl\vlog\core\coreapb3.v}
read_verilog -mode system_verilog {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\component\work\CoreAPB3_C0\CoreAPB3_C0.v}
read_verilog -mode system_verilog {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\component\work\PF_CLK_DIV_C0\PF_CLK_DIV_C0_0\PF_CLK_DIV_C0_PF_CLK_DIV_C0_0_PF_CLK_DIV.v}
read_verilog -mode system_verilog {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\component\work\PF_CLK_DIV_C0\PF_CLK_DIV_C0.v}
read_verilog -mode system_verilog {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\component\work\PF_INIT_MONITOR_C0\PF_INIT_MONITOR_C0_0\PF_INIT_MONITOR_C0_PF_INIT_MONITOR_C0_0_PF_INIT_MONITOR.v}
read_verilog -mode system_verilog {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\component\work\PF_INIT_MONITOR_C0\PF_INIT_MONITOR_C0.v}
read_verilog -mode system_verilog {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\component\work\PF_OSC_C0\PF_OSC_C0_0\PF_OSC_C0_PF_OSC_C0_0_PF_OSC.v}
read_verilog -mode system_verilog {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\component\work\PF_OSC_C0\PF_OSC_C0.v}
read_verilog -mode system_verilog -lib CORESYSSERVICES_PF_LIB {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\component\Actel\SgCore\PF_SYSTEM_SERVICES\3.0.103\rtl\vlog\core\CoreSysServices_PF_APBS.v}
read_verilog -mode system_verilog -lib CORESYSSERVICES_PF_LIB {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\component\Actel\SgCore\PF_SYSTEM_SERVICES\3.0.103\rtl\vlog\core\CoreSysServices_PF_MBXIF.v}
read_verilog -mode system_verilog -lib CORESYSSERVICES_PF_LIB {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\component\Actel\SgCore\PF_SYSTEM_SERVICES\3.0.103\rtl\vlog\core\CoreSysServices_PF_ReqArbiter.v}
read_verilog -mode system_verilog -lib CORESYSSERVICES_PF_LIB {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\component\Actel\SgCore\PF_SYSTEM_SERVICES\3.0.103\rtl\vlog\core\CoreSysServices_PF_SSIIF.v}
read_verilog -mode system_verilog -lib CORESYSSERVICES_PF_LIB {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\component\Actel\SgCore\PF_SYSTEM_SERVICES\3.0.103\rtl\vlog\core\CoreSysServices_PF_Ctrl.v}
read_verilog -mode system_verilog -lib CORESYSSERVICES_PF_LIB {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\component\work\PF_SYSTEM_SERVICES_C0\PF_SYSTEM_SERVICES_C0_0\rtl\vlog\core\PF_System_Services.v}
read_verilog -mode system_verilog {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\component\work\PF_SYSTEM_SERVICES_C0\PF_SYSTEM_SERVICES_C0.v}
read_verilog -mode system_verilog {D:\AdiSan\PolarFire_DSN_Reader\hdl\snvm_apb3_master.v}
read_verilog -mode system_verilog {D:\AdiSan\PolarFire_DSN_Reader\hdl\dsn_reader.v}
read_verilog -mode system_verilog {D:\AdiSan\PolarFire_DSN_Reader\hdl\start_sync.v}
read_verilog -mode system_verilog {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\component\work\dsn_top\dsn_top.v}
set_top_level {dsn_top}
read_sdc -component {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\component\work\PF_CLK_DIV_C0\PF_CLK_DIV_C0_0\PF_CLK_DIV_C0_PF_CLK_DIV_C0_0_PF_CLK_DIV.sdc}
derive_constraints
write_sdc {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\constraint\dsn_top_derived_constraints.sdc}
write_ndc {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\constraint\dsn_top_derived_constraints.ndc}
write_pdc {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\constraint\fp\dsn_top_derived_constraints.pdc}
