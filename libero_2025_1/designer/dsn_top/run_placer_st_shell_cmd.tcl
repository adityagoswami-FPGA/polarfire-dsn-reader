read_sdc -scenario "place_and_route" -netlist "optimized" -pin_separator "/" -ignore_errors {D:/AdiSan/PolarFire_DSN_Reader/libero_2025_1/designer/dsn_top/place_route.sdc}
set_options -tdpr_scenario "place_and_route" 
save
set_options -analysis_scenario "place_and_route"
report -type combinational_loops -format xml {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\designer\dsn_top\dsn_top_layout_combinational_loops.xml}
report -type slack {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\designer\dsn_top\pinslacks.txt}
set coverage [report \
    -type     constraints_coverage \
    -format   xml \
    -slacks   no \
    {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\designer\dsn_top\dsn_top_place_and_route_constraint_coverage.xml}]
set reportfile {D:\AdiSan\PolarFire_DSN_Reader\libero_2025_1\designer\dsn_top\coverage_placeandroute}
set fp [open $reportfile w]
puts $fp $coverage
close $fp