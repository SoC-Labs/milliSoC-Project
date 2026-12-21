


create_bd_design "ddr_design"

create_bd_cell -type ip -vlnv xilinx.com:ip:ddr4:2.2 ddr4_0

set_property -dict [list \
  CONFIG.C0.DDR4_MemoryPart {MTA4ATF51264HZ-2G6} \
  CONFIG.C0.DDR4_MemoryType {SODIMMs} \
  CONFIG.C0.DDR4_TimePeriod {1600} \
  CONFIG.C0.DDR4_isCustom {false} \
] [get_bd_cells ddr4_0]

set_property -dict [list CONFIG.C0.DDR4_AxiIDWidth.VALUE_SRC USER] [get_bd_cells ddr4_0]
set_property -dict [list \
  CONFIG.C0.DDR4_AxiDataWidth {64} \
  CONFIG.C0.DDR4_AxiIDWidth {10} \
] [get_bd_cells ddr4_0]

set_property CONFIG.C0.DDR4_InputClockPeriod {14080} [get_bd_cells ddr4_0]

make_bd_pins_external  [get_bd_cells ddr4_0]
make_bd_intf_pins_external  [get_bd_cells ddr4_0]

assign_bd_address -target_address_space /C0_DDR4_S_AXI_0 [get_bd_addr_segs ddr4_0/C0_DDR4_MEMORY_MAP/C0_DDR4_ADDRESS_BLOCK] -force

set_property range 512M [get_bd_addr_segs {C0_DDR4_S_AXI_0/SEG_ddr4_0_C0_DDR4_ADDRESS_BLOCK}]
set_property offset 0x90000000 [get_bd_addr_segs {C0_DDR4_S_AXI_0/SEG_ddr4_0_C0_DDR4_ADDRESS_BLOCK}]

set_property CONFIG.FREQ_HZ 71022727 [get_bd_intf_ports /C0_SYS_CLK_0]

make_wrapper -files [get_files ./vivado_project/millisoc.srcs/sources_1/bd/ddr_design/ddr_design.bd] -top
add_files -norecurse ./vivado_project/millisoc.gen/sources_1/bd/ddr_design/hdl/ddr_design_wrapper.v
