# Added later: PL clock pin from the lab manual's pin assignment (50 MHz oscillator, pin U18).
# Needed by the sequential designs in ex7/ and ex8/. I did not check the I/O standard against the board schematic.
set_property PACKAGE_PIN U18 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 20.000 -name sys_clk [get_ports clk]
