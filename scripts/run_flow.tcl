# Fresh batch only: never operates on a project already open in the GUI.
# DSN_BUILD_STAGE: synth, layout, timing, debug, probes, full (default).
proc run_dsn_flow {} {
    if {[llength [info commands sd_instantiate_component]]} {
        error "Run run_flow.tcl in a fresh Libero batch session, not an open project."
    }
    set project_root [file normalize [file join [file dirname [info script]] ..]]
    set release [get_libero_release]
    set fallback 0
    if {![string match "2025.2*" $release]} {
        if {[string match "2025.1*" $release] && [info exists ::env(DSN_ALLOW_2025_1)] && $::env(DSN_ALLOW_2025_1) eq "1"} {
            set fallback 1
            puts "WARNING: Explicit Libero 2025.1 compatibility build; not a 2025.2 build."
        } else {error "Required Libero2025.2; found $release"}
    }
    set project_dir [file join $project_root [expr {$fallback ? "libero_2025_1" : "libero"}]]
    set stage full
    if {[info exists ::env(DSN_BUILD_STAGE)]} {set stage $::env(DSN_BUILD_STAGE)}
    if {$stage ni {synth layout timing debug probes full}} {error "Invalid build stage: $stage"}
    open_project -file [file join $project_dir PolarFire_DSN_Reader.prjx]
    source [file join $project_root scripts build_steps.tcl]
    dsn_build_steps $project_root $project_dir $stage
}
run_dsn_flow
