
#========================================
# SDC for 4-bit Array Multiplier
#========================================

# Virtual clock
create_clock -name virtual_clk -period 10

# Clock uncertainty
set_clock_uncertainty 0.2 [get_clocks virtual_clk]

# Input delay constraints
set_input_delay 2 -clock virtual_clk \
[get_ports {A[0] A[1] A[2] A[3] B[0] B[1] B[2] B[3]}]

# Input transition
set_input_transition 0.1 \
[get_ports {A[0] A[1] A[2] A[3] B[0] B[1] B[2] B[3]}]

# Output delay constraints
set_output_delay 2 -clock virtual_clk \
[get_ports {P[0] P[1] P[2] P[3] P[4] P[5] P[6] P[7]}]

# Output load
set_load 0.05 \
[get_ports {P[0] P[1] P[2] P[3] P[4] P[5] P[6] P[7]}]

#========================================
# End of SDC
#========================================
