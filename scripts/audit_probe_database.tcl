# Offline read-only SQLite audit of the generated SmartDebug probe database.
# Uses Python 3's documented sqlite3 URI mode=ro. No hardware is connected.
set root [file normalize [file join [file dirname [info script]] ..]]
set flavor libero
if {[string match "2025.1*" [get_libero_release]]} {set flavor libero_2025_1}
set database [file join $root $flavor designer dsn_top dsn_top_probe.db]
set python_code {
import pathlib
import re
import sqlite3
import sys

database = pathlib.Path(sys.argv[1]).resolve()
connection = sqlite3.connect(database.as_uri() + '?mode=ro', uri=True)
rows = connection.execute(
    'SELECT name, sleDebugName, forLiveActiveProbe, address FROM probeTable '
    'WHERE forLiveActiveProbe = 1 AND name LIKE ?', ('%:dsn_reader_0/%',)
).fetchall()
connection.close()
print('DSN_PROBE_DATABASE', database)
pattern = re.compile(r':dsn_reader_0/(dsn|service_status|error_code)(?:_1)?\[(\d+)\]:(Q|QN)$')
matched = {'dsn': {}, 'service_status': {}, 'error_code': {}}
for name, debug_name, active, address in rows:
    match = pattern.search(name)
    if match:
        signal, bit, polarity = match.groups()
        matched[signal][int(bit)] = (name, debug_name, active, address, polarity)

failed = False
for signal, width in [('dsn', 128), ('service_status', 16), ('error_code', 8)]:
    bits = matched[signal]
    missing = sorted(set(range(width)) - set(bits))
    invalid = [bit for bit, row in bits.items() if row[2] != 1 or row[3] <= 0]
    if missing or invalid or len(bits) != width:
        print('FAIL', signal, 'expected', width, 'found', len(bits), 'missing', missing, 'invalid', invalid)
        failed = True
    else:
        print('PASS', signal, 'width', width, 'indices', '0..' + str(width - 1))
    for bit in sorted(bits):
        name, debug_name, active, address, polarity = bits[bit]
        print('PROBE', signal, bit, 'active=' + str(active), 'address=' + str(address), 'polarity=' + polarity, name)
if failed:
    sys.exit(1)
print('DSN_PROBE_DATABASE_AUDIT_COMPLETE 152_active_addressed_register_bits')
}
puts [exec python -c $python_code $database]
