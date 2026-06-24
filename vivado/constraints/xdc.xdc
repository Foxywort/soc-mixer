# 系统时钟和复位
set_property -dict {IOSTANDARD LVCMOS33 PACKAGE_PIN U18} [get_ports sys_clk]
set_property -dict {IOSTANDARD LVCMOS33 PACKAGE_PIN J15} [get_ports sys_rst_n]

# 第一路 DAC（混频信号输出）
set_property -dict {IOSTANDARD LVCMOS33 PACKAGE_PIN G18} [get_ports dac1_clk]
set_property -dict {IOSTANDARD LVCMOS33 PACKAGE_PIN L14} [get_ports {dac1_data[7]}]
set_property -dict {IOSTANDARD LVCMOS33 PACKAGE_PIN K17} [get_ports {dac1_data[6]}]
set_property -dict {IOSTANDARD LVCMOS33 PACKAGE_PIN L15} [get_ports {dac1_data[5]}]
set_property -dict {IOSTANDARD LVCMOS33 PACKAGE_PIN K18} [get_ports {dac1_data[4]}]
set_property -dict {IOSTANDARD LVCMOS33 PACKAGE_PIN L16} [get_ports {dac1_data[3]}]
set_property -dict {IOSTANDARD LVCMOS33 PACKAGE_PIN K14} [get_ports {dac1_data[2]}]
set_property -dict {IOSTANDARD LVCMOS33 PACKAGE_PIN L17} [get_ports {dac1_data[1]}]
set_property -dict {IOSTANDARD LVCMOS33 PACKAGE_PIN J14} [get_ports {dac1_data[0]}]

# 第二路 DAC（DDS1原始信号对比）
set_property -dict {IOSTANDARD LVCMOS33 PACKAGE_PIN Y17} [get_ports dac2_clk]
set_property -dict {IOSTANDARD LVCMOS33 PACKAGE_PIN V15} [get_ports {dac2_data[7]}]
set_property -dict {IOSTANDARD LVCMOS33 PACKAGE_PIN Y14} [get_ports {dac2_data[6]}]
set_property -dict {IOSTANDARD LVCMOS33 PACKAGE_PIN W15} [get_ports {dac2_data[5]}]
set_property -dict {IOSTANDARD LVCMOS33 PACKAGE_PIN W14} [get_ports {dac2_data[4]}]
set_property -dict {IOSTANDARD LVCMOS33 PACKAGE_PIN V11} [get_ports {dac2_data[3]}]
set_property -dict {IOSTANDARD LVCMOS33 PACKAGE_PIN Y13} [get_ports {dac2_data[2]}]
set_property -dict {IOSTANDARD LVCMOS33 PACKAGE_PIN V10} [get_ports {dac2_data[1]}]
set_property -dict {IOSTANDARD LVCMOS33 PACKAGE_PIN Y12} [get_ports {dac2_data[0]}]