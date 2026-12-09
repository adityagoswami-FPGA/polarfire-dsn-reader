# START is an asynchronous mechanical input. This cuts its path to the first
# synchronizer flop, not the timed first-to-second synchronizer connection.
set_false_path -from [get_ports {start}]

# LEDs have no external synchronous receiver or input setup/hold requirement.
set_false_path -to [get_ports {done pass}]
