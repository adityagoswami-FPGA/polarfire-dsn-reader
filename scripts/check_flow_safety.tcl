# Negative control using only the new DSN project, never the original.
set root [file normalize [file join [file dirname [info script]] ..]]
set flavor libero
if {[string match "2025.1*" [get_libero_release]]} {set flavor libero_2025_1}
open_project -file [file join $root $flavor PolarFire_DSN_Reader.prjx]
set stage full
set before [get_tool_state -name {PLACEROUTE}]
foreach script {create_project.tcl run_flow.tcl} {
    if {![catch {source [file join $root scripts $script]} message]} {
        error "$script did not reject an already open project"
    }
    if {![string match "*fresh Libero batch session*" $message]} {error $message}
    puts "PASS already_open_project_guard $script: $message"
}
if {$before ne [get_tool_state -name {PLACEROUTE}]} {error "Tool state changed during guard test"}
close_project -save 0
puts "DSN_FLOW_SAFETY_COMPLETE"
