# Written by Synplify Pro version map202309act, Build 395R. Synopsys Run ID: sid1796638364 
# Top Level Design Parameters 

# Clocks 
create_clock -period 5.869 -waveform {0.000 2.934} -name {osc_rc160mhz} [get_pins {PF_OSC_C0_0/PF_OSC_C0_0/I_OSC_160/CLK}] 

# Virtual Clocks 

# Generated Clocks 
create_generated_clock -name {PF_CLK_DIV_C0_0/PF_CLK_DIV_C0_0/I_CD/Y_DIV} -divide_by {4} -source [get_pins {PF_CLK_DIV_C0_0/PF_CLK_DIV_C0_0/I_CD/A}]  [get_pins {PF_CLK_DIV_C0_0/PF_CLK_DIV_C0_0/I_CD/Y_DIV}] 

# Paths Between Clocks 

# Multicycle Constraints 

# Point-to-point Delay Constraints 

# False Path Constraints 
set_false_path -from [get_ports {start}] 
set_false_path -to [get_ports {done pass}] 

# Output Load Constraints 

# Driving Cell Constraints 

# Input Delay Constraints 

# Output Delay Constraints 

# Wire Loads 

# Other Constraints 

# syn_hier Attributes 

# set_case Attributes 

# Clock Delay Constraints 

# syn_mode Attributes 

# Cells 

# Port DRC Rules 

# Input Transition Constraints 

# Unused constraints (intentionally commented out) 


# Non-forward-annotatable constraints (intentionally commented out) 

# Block Path constraints 

