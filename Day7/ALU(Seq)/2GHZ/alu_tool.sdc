# ####################################################################

#  Created by Genus(TM) Synthesis Solution 23.11-s100_1 on Tue Jun 09 10:03:12 IST 2026

# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design bit_alu

create_clock -name "clk" -period 0.5 -waveform {0.0 0.25} [get_ports clk]
set_clock_transition 0.05 [get_clocks clk]
set_clock_gating_check -setup 0.0 
set_input_delay -clock [get_clocks clk] -add_delay -max 0.2 [get_ports rst]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.2 [get_ports {a[3]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.2 [get_ports {a[2]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.2 [get_ports {a[1]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.2 [get_ports {a[0]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.2 [get_ports {b[3]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.2 [get_ports {b[2]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.2 [get_ports {b[1]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.2 [get_ports {b[0]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.2 [get_ports {c[3]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.2 [get_ports {c[2]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.2 [get_ports {c[1]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.2 [get_ports {c[0]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.2 [get_ports {cout[7]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.2 [get_ports {cout[6]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.2 [get_ports {cout[5]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.2 [get_ports {cout[4]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.2 [get_ports {cout[3]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.2 [get_ports {cout[2]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.2 [get_ports {cout[1]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.2 [get_ports {cout[0]}]
set_wire_load_mode "enclosed"
set_clock_uncertainty -setup 0.005 [get_ports clk]
set_clock_uncertainty -hold 0.005 [get_ports clk]
