set_device -family {PolarFire} -die {MPF300TS} -speed {STD}
read_adl {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\designer\dsn_top\dsn_top.adl}
read_afl {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\designer\dsn_top\dsn_top.afl}
map_netlist
read_sdc {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\constraint\dsn_top_derived_constraints.sdc}
read_sdc {D:\AdiSan\PolarFire_DSN_Reader\constraint\dsn_io.sdc}
check_constraints {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\constraint\placer_sdc_errors.log}
estimate_jitter -report {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\designer\dsn_top\place_and_route_jitter_report.txt}
write_sdc -mode layout {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\designer\dsn_top\place_route.sdc}
