# Run from this simulation directory (run_simulation.ps1 does this).
# Compile strictly as Verilog-2001: no SystemVerilog flag or vendor libraries.
onerror {quit -force -code 1}
onbreak {resume}
set project_root [file normalize ..]
set work_dir [file normalize dsn_tb_work]
if {![file exists "$work_dir/_info"]} {vlib $work_dir}
set local_ini "$project_root/simulation/modelsim.ini"
vmap -modelsimini $local_ini dsn_tb_work $work_dir
vlog -vlog01compat -work dsn_tb_work "$project_root/hdl/start_sync.v" "$project_root/hdl/snvm_apb3_master.v" "$project_root/hdl/dsn_reader.v" "$project_root/stimulus/tb_dsn_reader.v"
vsim -modelsimini $local_ini -t 1ps dsn_tb_work.tb_dsn_reader
set NoQuitOnFinish 1
run -all
set failure_count [examine -radix decimal sim:/tb_dsn_reader/failures]
set completed [examine -radix unsigned sim:/tb_dsn_reader/finished]
if {$failure_count != 0 || $completed != 1} {
    echo "FAIL regression exit: failures=$failure_count finished=$completed"
    quit -force -code 1
}
echo "PASS regression exit: failures=0 finished=1"
quit -force -code 0
