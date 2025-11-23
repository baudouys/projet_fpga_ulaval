set_property PACKAGE_PIN T16 [get_ports {DATA_IN[9]}]
set_property PACKAGE_PIN W13 [get_ports {DATA_IN[8]}]
set_property PACKAGE_PIN V18 [get_ports {DATA_IN[7]}]
set_property PACKAGE_PIN V17 [get_ports {DATA_IN[6]}]
set_property PACKAGE_PIN U15 [get_ports {DATA_IN[5]}]
set_property PACKAGE_PIN U14 [get_ports {DATA_IN[4]}]
set_property PACKAGE_PIN R14 [get_ports {DATA_IN[3]}]
set_property PACKAGE_PIN P14 [get_ports {DATA_IN[2]}]
set_property PACKAGE_PIN T15 [get_ports {DATA_IN[1]}]
set_property PACKAGE_PIN T14 [get_ports {DATA_IN[0]}]

set_property PACKAGE_PIN G15 [get_ports START]
set_property PACKAGE_PIN P15 [get_ports RESET]

set_property PACKAGE_PIN K17 [get_ports CLK]

set_property PACKAGE_PIN V12 [get_ports OCCUPE]
set_property PACKAGE_PIN W16 [get_ports TERMINE]
set_property PACKAGE_PIN Y14 [get_ports TX]

set_property CLOCK_BUFFER_TYPE NONE [get_ports RESET]

set_property IOSTANDARD LVCMOS33 [get_ports {DATA_IN[*] START RESET CLK OCCUPE TERMINE TX}]

#set_property -dict {PACKAGE_PIN W13 IOSTANDARD LVCMOS33} [get_ports TOGGLE_TX]
#set_property -dict {PACKAGE_PIN J15 IOSTANDARD LVCMOS33} [get_ports LED]
#set_property -dict {IOSTANDARD LVCMOS33 PACKAGE_PIN Y14} [get_ports TX]

#set_property IOSTANDARD LVCMOS33 [get_ports {DATA_IN[*]}]
#set_property IOSTANDARD LVCMOS33 [get_ports START]
#set_property IOSTANDARD LVCMOS33 [get_ports RESET]
#set_property IOSTANDARD LVCMOS33 [get_ports CLK]
#set_property IOSTANDARD LVCMOS33 [get_ports OCCUPE]
#set_property IOSTANDARD LVCMOS33 [get_ports TERMINE]
#set_property IOSTANDARD LVCMOS33 [get_ports TX]
#set_property IOSTANDARD LVCMOS33 [get_ports {LED[*]}]

#set_property PACKAGE_PIN Y17 [get_ports {LED[5]}]
#set_property PACKAGE_PIN T17 [get_ports {LED[4]}]
#set_property PACKAGE_PIN U17 [get_ports {LED[3]}]
#set_property PACKAGE_PIN V13 [get_ports {LED[2]}]
#set_property PACKAGE_PIN H15 [get_ports {LED[1]}]
#set_property PACKAGE_PIN J15 [get_ports {LED[0]}]

