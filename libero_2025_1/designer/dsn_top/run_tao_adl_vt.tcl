set_device -family {PolarFire} -die {MPF300TS} -speed {STD}
read_adl {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\designer\dsn_top\dsn_top.adl}
read_afl {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\designer\dsn_top\dsn_top.afl}
map_netlist
read_sdc {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\constraint\dsn_top_derived_constraints.sdc}
read_sdc {D:\AdiSan\PolarFire_DSN_Reader\constraint\dsn_io.sdc}
check_constraints {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\constraint\timing_sdc_errors.log}
estimate_jitter -report {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\designer\dsn_top\timing_analysis_jitter_report.txt}
write_sdc -mode smarttime {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\designer\dsn_top\timing_analysis.sdc}
