# Read-only Libero API inventory. No design or hardware is opened.
puts "DSN_LIBERO_RELEASE [get_libero_release]"
puts "DSN_LIBERO_VERSION [get_libero_version]"
foreach command {new_project create_hdl_core hdl_core_add_bif hdl_core_assign_bif_signal sd_instantiate_hdl_core sd_instantiate_component sd_connect_pins sd_mark_pins_unused generate_component derive_constraints_sdc configure_tool run_tool export_smart_debug_data export_netlist_file} {
    puts "DSN_API $command [info commands $command]"
}
puts "DSN_INVENTORY_COMPLETE"
