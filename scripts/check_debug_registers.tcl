# Offline audit of named SLE registers, not a live hardware read.
proc check_dsn_debug_registers {} {
    set root [file normalize [file join [file dirname [info script]] ..]]
    foreach filename {dsn_top_compiled.v dsn_top_implemented.v} {
        set path [file join $root logs $filename]
        set channel [open $path r]
        set netlist [read $channel]
        close $channel
        puts "DSN_REGISTER_AUDIT $filename"
        foreach {name width} {dsn 128 service_status 16 error_code 8} {
            set pattern [format {SLE[[:space:]]+\\%s_1\[([0-9]+)\][[:space:]]+\(} $name]
            set found [regexp -all -inline $pattern $netlist]
            set bits {}
            foreach {match bit} $found {lappend bits $bit}
            set bits [lsort -unique -integer $bits]
            if {[llength $bits] != $width} {
                error "$filename: $name requires $width SLEs; found [llength $bits]"
            }
            for {set bit 0} {$bit < $width} {incr bit} {
                if {$bit ni $bits} {error "$filename: missing $name bit $bit"}
            }
            puts "PASS $name width=$width indices=0..[expr {$width-1}]"
        }
    }
    puts "DSN_REGISTER_AUDIT_COMPLETE 152_named_SLE_bits_per_netlist"
}
check_dsn_debug_registers
