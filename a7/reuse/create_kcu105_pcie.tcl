# KCU105 Gen3 x8 XDMA. Export BAR AXI-Lite and 64-bit DMA in the SoC domain.
create_bd_design kcu105_pcie
set endpoint [create_bd_cell -type ip -vlnv xilinx.com:ip:xdma:4.1 XDMA]
set_property -dict [list CONFIG.pl_link_cap_max_link_width X8 \
    CONFIG.pl_link_cap_max_link_speed 8.0_GT/s CONFIG.axi_data_width 256_bit \
    CONFIG.axisten_freq 250 CONFIG.xdma_axi_intf_mm AXI_Memory_Mapped \
    CONFIG.xdma_rnum_chnl 1 CONFIG.xdma_wnum_chnl 1 CONFIG.pf0_device_id 9038 \
    CONFIG.axilite_master_en true CONFIG.axilite_master_size 64 \
    CONFIG.axilite_master_scale Kilobytes CONFIG.pciebar2axibar_axil_master 0x00000000] $endpoint
set perst [create_bd_port -dir I -type rst pcie_perst_n]
set_property CONFIG.POLARITY ACTIVE_LOW $perst
connect_bd_net $perst [get_bd_pins XDMA/sys_rst_n]
foreach pin {sys_clk sys_clk_gt} {
    set ref [create_bd_port -dir I -type clk $pin]
    set_property CONFIG.FREQ_HZ 100000000 $ref
    connect_bd_net $ref [get_bd_pins XDMA/$pin]
}
set pcclk [create_bd_port -dir O -type clk pcie_aclk]
connect_bd_net $pcclk [get_bd_pins XDMA/axi_aclk]
set pcrst [create_bd_port -dir O -type rst pcie_axi_aresetn]
set_property CONFIG.POLARITY ACTIVE_LOW $pcrst
connect_bd_net $pcrst [get_bd_pins XDMA/axi_aresetn]
set lanes [get_bd_intf_pins XDMA/pcie_mgt]
create_bd_intf_port -mode Master -vlnv [get_property VLNV $lanes] pcie
connect_bd_intf_net [get_bd_intf_ports pcie] $lanes

set bar [create_bd_intf_port -mode Master -vlnv xilinx.com:interface:aximm_rtl:1.0 M_AXI_BAR]
set_property -dict [list CONFIG.PROTOCOL AXI4LITE CONFIG.ADDR_WIDTH 32 CONFIG.DATA_WIDTH 32] $bar
set dma [create_bd_intf_port -mode Master -vlnv xilinx.com:interface:aximm_rtl:1.0 M_AXI_DMA]
set_property -dict [list CONFIG.PROTOCOL AXI4 CONFIG.ADDR_WIDTH 48 CONFIG.DATA_WIDTH 64 \
    CONFIG.ID_WIDTH 0 CONFIG.HAS_QOS 1 CONFIG.HAS_REGION 0 \
    CONFIG.NUM_READ_OUTSTANDING 4 CONFIG.NUM_WRITE_OUTSTANDING 4] $dma
set clk [create_bd_port -dir I -type clk soc_aclk]
set_property -dict [list CONFIG.FREQ_HZ 50000000 \
    CONFIG.ASSOCIATED_BUSIF M_AXI_BAR:M_AXI_DMA CONFIG.ASSOCIATED_RESET soc_aresetn] $clk
set rst [create_bd_port -dir I -type rst soc_aresetn]
set_property CONFIG.POLARITY ACTIVE_LOW $rst
set dma_rst [create_bd_port -dir I -type rst pcie_cdc_aresetn]
set_property CONFIG.POLARITY ACTIVE_LOW $dma_rst

set bar_cdc [create_bd_cell -type ip -vlnv xilinx.com:ip:axi_clock_converter:2.1 BarCDC]
set_property -dict [list CONFIG.PROTOCOL AXI4LITE CONFIG.DATA_WIDTH 32 \
    CONFIG.ADDR_WIDTH 32 CONFIG.ID_WIDTH 0 CONFIG.ACLK_ASYNC 1 \
    CONFIG.SYNCHRONIZATION_STAGES 3] $bar_cdc
set dma_sc [create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:1.0 DMACDC]
set_property -dict [list CONFIG.NUM_SI 1 CONFIG.NUM_MI 1 CONFIG.NUM_CLKS 2] $dma_sc
connect_bd_intf_net [get_bd_intf_pins XDMA/M_AXI_LITE] [get_bd_intf_pins BarCDC/S_AXI]
connect_bd_intf_net [get_bd_intf_pins BarCDC/M_AXI] $bar
connect_bd_intf_net [get_bd_intf_pins XDMA/M_AXI] [get_bd_intf_pins DMACDC/S00_AXI]
connect_bd_intf_net [get_bd_intf_pins DMACDC/M00_AXI] $dma

connect_bd_net [get_bd_pins XDMA/axi_aclk] \
    [get_bd_pins BarCDC/s_axi_aclk] [get_bd_pins DMACDC/aclk]
connect_bd_net $clk [get_bd_pins BarCDC/m_axi_aclk] [get_bd_pins DMACDC/aclk1]
connect_bd_net $dma_rst [get_bd_pins BarCDC/s_axi_aresetn] [get_bd_pins DMACDC/aresetn]
connect_bd_net $rst [get_bd_pins BarCDC/m_axi_aresetn]

foreach {width names} {
    1 {usr_irq_req cfg_mgmt_read cfg_mgmt_write cfg_mgmt_type1_cfg_reg_access}
    4 {cfg_mgmt_byte_enable}
    19 {cfg_mgmt_addr}
    32 {cfg_mgmt_write_data}
} {
    set pins {}
    foreach name $names {
        set pin [get_bd_pins -quiet XDMA/$name]
        if {[llength $pin]} {lappend pins $pin}
    }
    if {[llength $pins]} {
        set zero [create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 FasePCIeZero$width]
        set_property -dict [list CONFIG.CONST_WIDTH $width CONFIG.CONST_VAL 0] $zero
        connect_bd_net [get_bd_pins $zero/dout] {*}$pins
    }
}
set bar_seg [get_bd_addr_segs -of_objects $bar]
set dma_seg [get_bd_addr_segs -of_objects $dma]
if {[llength $bar_seg] != 1 || [llength $dma_seg] != 1} {
    error "Unexpected output address maps: BAR=$bar_seg, DMA=$dma_seg"
}
assign_bd_address -offset 0 -range 0x10000 -target_address_space \
    [get_bd_addr_spaces XDMA/M_AXI_LITE] $bar_seg -force
assign_bd_address -offset 0x80000000 -range 0x80000000 -target_address_space \
    [get_bd_addr_spaces XDMA/M_AXI] $dma_seg -force
validate_bd_design
save_bd_design
puts "CVA6_PCIE_BD_VALIDATED"
