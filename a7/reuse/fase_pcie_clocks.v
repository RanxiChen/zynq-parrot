// PCIe slot reference clock and common reset assertion for the private AXI CDC.
module fase_pcie_clocks (
    input wire refclk_p, input wire refclk_n,
    input wire perst_n,
    input wire pcie_aclk, input wire fase_aclk,
    input wire pcie_resetn, input wire fase_resetn,

    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 sys_clk CLK" *)
    (* X_INTERFACE_PARAMETER = "FREQ_HZ 100000000" *)
    output wire sys_clk,
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 sys_clk_gt CLK" *)
    (* X_INTERFACE_PARAMETER = "FREQ_HZ 100000000" *)
    output wire sys_clk_gt,

    (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_LOW" *)
    output wire pcie_cdc_resetn,
    (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_LOW" *)
    output wire fase_cdc_resetn
);
    IBUFDS_GTE3 refclk (.CEB(1'b0), .I(refclk_p), .IB(refclk_n),
        .O(sys_clk_gt), .ODIV2(sys_clk));

    // Only the BAR bridge is reset by link reset; the BOOM reset is independent.
    // The PCIe hard block's sys_rst_n comes directly from the slot in the BD.
    wire cdc_resetn = perst_n && pcie_resetn && fase_resetn;
    xpm_cdc_async_rst #(.DEST_SYNC_FF(4), .INIT_SYNC_FF(0), .RST_ACTIVE_HIGH(0))
        pcie_reset_sync (.src_arst(cdc_resetn), .dest_clk(pcie_aclk), .dest_arst(pcie_cdc_resetn));
    xpm_cdc_async_rst #(.DEST_SYNC_FF(4), .INIT_SYNC_FF(0), .RST_ACTIVE_HIGH(0))
        fase_reset_sync (.src_arst(cdc_resetn), .dest_clk(fase_aclk), .dest_arst(fase_cdc_resetn));
endmodule
