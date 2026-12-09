set_device \
    -family  PolarFire \
    -die     PA5M300TS \
    -package fcg1152 \
    -speed   STD \
    -tempr   {IND} \
    -voltr   {IND}
set_def {VOLTAGE} {1.0}
set_def {VCCI_1.2_VOLTR} {IND}
set_def {VCCI_1.5_VOLTR} {IND}
set_def {VCCI_1.8_VOLTR} {IND}
set_def {VCCI_2.5_VOLTR} {IND}
set_def {VCCI_3.3_VOLTR} {IND}
set_def {RTG4_MITIGATION_ON} {0}
set_def USE_CONSTRAINTS_FLOW 1
set_def NETLIST_TYPE EDIF
set_name dsn_top
set_workdir {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\designer\dsn_top}
set_log     {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\designer\dsn_top\dsn_top_sdc.log}
set_design_state pre_layout
