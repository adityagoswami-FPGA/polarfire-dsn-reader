set_device -fam PolarFire
read_verilog -top_module_name {dsn_top} \
    -file {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\synthesis\dsn_top.vm}
write_verilog -file {D:/AdiSan/PolarFire_DSN_Reader/logs/dsn_top_implemented.v}
