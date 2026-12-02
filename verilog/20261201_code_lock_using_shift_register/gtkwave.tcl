gtkwave::loadFile "dump.vcd"

set all_signals [list]

lappend all_signals testbench.clock
lappend all_signals testbench.reset
lappend all_signals testbench.in
lappend all_signals testbench.edge_detected
lappend all_signals testbench.pulse_1_detected
lappend all_signals testbench.pulse_2_detected
lappend all_signals testbench.pulse_3_detected
lappend all_signals testbench.dot_dash_detected

set num_added [ gtkwave::addSignalsFromList $all_signals ]

gtkwave::/Time/Zoom/Zoom_Full
