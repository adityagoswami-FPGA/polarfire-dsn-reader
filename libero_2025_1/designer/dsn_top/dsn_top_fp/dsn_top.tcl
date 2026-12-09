open_project -project {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\designer\dsn_top\dsn_top_fp\dsn_top.pro}
enable_device -name {MPF300TS} -enable 1
set_programming_file -name {MPF300TS} -file {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\designer\dsn_top\dsn_top.ppd}
set_programming_action -action {DEVICE_INFO} -name {MPF300TS} 
run_selected_actions
save_project
close_project
