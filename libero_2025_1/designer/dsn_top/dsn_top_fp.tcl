new_project \
         -name {dsn_top} \
         -location {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\designer\dsn_top\dsn_top_fp} \
         -mode {chain} \
         -connect_programmers {FALSE}
add_actel_device \
         -device {MPF300TS} \
         -name {MPF300TS}
enable_device \
         -name {MPF300TS} \
         -enable {TRUE}
save_project
close_project
