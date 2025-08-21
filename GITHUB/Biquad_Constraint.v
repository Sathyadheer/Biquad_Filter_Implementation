
1 # Create a virtual clock
2 create_clock - period 10.000 - name virtual - waveform
{0.000 5.000} - add [ get_ports clk ]
3
4 # Input Delays
5 set_input_delay - clock virtual - min 0.9 - max 1.1 [
get_ports a ]
6 set_input_delay - clock virtual - min 0.9 - max 1.1 [
get_ports b ]
7 set_input_delay - clock virtual - min 0.9 - max 1.1 [
get_ports c ]
8 set_input_delay - clock virtual - min 0.9 - max 1.1 [
get_ports d ]
9 set_input_delay - clock virtual - min 0.9 - max 1.1 [
get_ports rst ]
10 set_input_delay - clock virtual - min 0.9 - max 1.1 [
get_ports inp ]
11
12 # Output Delays
13 set_output_delay - clock virtual - min 0.1 - max 0.9 [
get_ports out ]