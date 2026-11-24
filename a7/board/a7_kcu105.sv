// KCU105 board shell around the pinned BlackParrot processor subsystem.
module a7_kcu105
  import a7_axi_pkg::*;
  (input wire sys_clk_p, sys_clk_n, sys_reset
   , input wire dram_clk_p, dram_clk_n
   , input wire uart_rx_i
   , output wire uart_tx_o
   , output wire [2:0] board_led_o
   , output wire c0_ddr4_act_n
   , output wire [16:0] c0_ddr4_adr
   , output wire [1:0] c0_ddr4_ba
   , output wire [0:0] c0_ddr4_bg, c0_ddr4_cke, c0_ddr4_odt, c0_ddr4_cs_n
   , output wire [0:0] c0_ddr4_ck_t, c0_ddr4_ck_c
   , output wire c0_ddr4_reset_n
   , inout wire [7:0] c0_ddr4_dm_dbi_n, c0_ddr4_dqs_t, c0_ddr4_dqs_c
   , inout wire [63:0] c0_ddr4_dq
`ifdef A7_PCIE
   , input wire pcie_refclk_p, pcie_refclk_n, pcie_perst_n
   , input wire [7:0] pcie_rxp, pcie_rxn
   , output wire [7:0] pcie_txp, pcie_txn
`endif
   );

  wire ref_clk, clk, locked;
  IBUFDS sys_ref (.I(sys_clk_p), .IB(sys_clk_n), .O(ref_clk));
  a7_clock clkwiz (.clk_in1(ref_clk), .reset(sys_reset), .clk_50(clk), .locked(locked));
  wire board_reset;
  xpm_cdc_async_rst #(.DEST_SYNC_FF(4), .INIT_SYNC_FF(0), .RST_ACTIVE_HIGH(1))
    reset_sync (.src_arst(sys_reset | ~locked), .dest_clk(clk), .dest_arst(board_reset));

  wire ddr_calibrated, calib_sync;
  xpm_cdc_single #(.DEST_SYNC_FF(2), .INIT_SYNC_FF(0), .SRC_INPUT_REG(0))
    ddr_ready_sync (.src_clk(1'b0), .src_in(ddr_calibrated),
                    .dest_clk(clk), .dest_out(calib_sync));

  wire memory_ready = calib_sync & ~board_reset;
  wire reset, isolate_mem, memory_idle;
  wire rt_clk = clk;
  request_t core_req, ddr_req;
  response_t core_rsp, ddr_rsp;
  a7_ddr_gate memory_gate
    (.clk, .reset(board_reset), .accept_new(memory_ready & ~isolate_mem),
     .upstream(core_req), .reply(core_rsp),
     .downstream(ddr_req), .memory_reply(ddr_rsp), .isolated(memory_idle));

  kcu105_ddr_wrapper ddr
    (.axi_clock(clk), .axi_resetn(~board_reset), .sys_reset(sys_reset),
     .init_calib_complete(ddr_calibrated),
     .default_sysclk_300_clk_p(dram_clk_p), .default_sysclk_300_clk_n(dram_clk_n),
     .ddr4_sdram_reset_n(c0_ddr4_reset_n),
     .ddr4_sdram_ck_t(c0_ddr4_ck_t),
     .ddr4_sdram_ck_c(c0_ddr4_ck_c),
     .ddr4_sdram_act_n(c0_ddr4_act_n),
     .ddr4_sdram_adr(c0_ddr4_adr),
     .ddr4_sdram_ba(c0_ddr4_ba),
     .ddr4_sdram_bg(c0_ddr4_bg),
     .ddr4_sdram_cke(c0_ddr4_cke),
     .ddr4_sdram_odt(c0_ddr4_odt),
     .ddr4_sdram_cs_n(c0_ddr4_cs_n),
     .ddr4_sdram_dm_n(c0_ddr4_dm_dbi_n),
     .ddr4_sdram_dq(c0_ddr4_dq),
     .ddr4_sdram_dqs_c(c0_ddr4_dqs_c),
     .ddr4_sdram_dqs_t(c0_ddr4_dqs_t),
     .S_AXI_awaddr(ddr_req.aw.addr[30:0]),
     .S_AXI_awvalid(ddr_req.aw.valid),
     .S_AXI_awready(ddr_rsp.awready),
     .S_AXI_awid(ddr_req.aw.id),
     .S_AXI_awlock(ddr_req.aw.lock),
     .S_AXI_awcache(ddr_req.aw.cache),
     .S_AXI_awprot(ddr_req.aw.prot),
     .S_AXI_awlen(ddr_req.aw.len),
     .S_AXI_awsize(ddr_req.aw.size),
     .S_AXI_awburst(ddr_req.aw.burst),
     .S_AXI_awqos(ddr_req.aw.qos),
     .S_AXI_wdata(ddr_req.wdata),
     .S_AXI_wvalid(ddr_req.wvalid),
     .S_AXI_wready(ddr_rsp.wready),
     .S_AXI_wlast(ddr_req.wlast),
     .S_AXI_wstrb(ddr_req.wstrb),
     .S_AXI_bvalid(ddr_rsp.bvalid),
     .S_AXI_bready(ddr_req.bready),
     .S_AXI_bid(ddr_rsp.bid),
     .S_AXI_bresp(ddr_rsp.bresp),
     .S_AXI_araddr(ddr_req.ar.addr[30:0]),
     .S_AXI_arvalid(ddr_req.ar.valid),
     .S_AXI_arready(ddr_rsp.arready),
     .S_AXI_arid(ddr_req.ar.id),
     .S_AXI_arlock(ddr_req.ar.lock),
     .S_AXI_arcache(ddr_req.ar.cache),
     .S_AXI_arprot(ddr_req.ar.prot),
     .S_AXI_arlen(ddr_req.ar.len),
     .S_AXI_arsize(ddr_req.ar.size),
     .S_AXI_arburst(ddr_req.ar.burst),
     .S_AXI_arqos(ddr_req.ar.qos),
     .S_AXI_rdata(ddr_rsp.rdata),
     .S_AXI_rvalid(ddr_rsp.rvalid),
     .S_AXI_rready(ddr_req.rready),
     .S_AXI_rid(ddr_rsp.rid),
     .S_AXI_rlast(ddr_rsp.rlast),
     .S_AXI_rresp(ddr_rsp.rresp));

  wire m_axil_awvalid;
  wire m_axil_awready;
  wire m_axil_wvalid;
  wire m_axil_wready;
  wire m_axil_bvalid;
  wire m_axil_bready;
  wire m_axil_arvalid;
  wire m_axil_arready;
  wire m_axil_rvalid;
  wire m_axil_rready;
  wire boot_fault, fase_fault;
  wire [7:0] ctrl_status, rx_data, tx_data;
  wire rx_valid, rx_ready, tx_valid, tx_ready;
  wire [15:0] transport_status;
  wire controller_ready = ctrl_status[7] & ~boot_fault & ~fase_fault;
  assign board_led_o = {boot_fault | fase_fault | transport_status[2],
                        controller_ready, memory_ready};
  a7_status status_probe (.clk, .probe_in0(transport_status));

  a7_io_error unused_io
    (.clk, .reset, .awvalid(m_axil_awvalid), .wvalid(m_axil_wvalid),
     .bready(m_axil_bready), .arvalid(m_axil_arvalid), .rready(m_axil_rready),
     .awready(m_axil_awready), .wready(m_axil_wready),
     .bvalid(m_axil_bvalid), .arready(m_axil_arready), .rvalid(m_axil_rvalid));

  a7_fase_system system
    (.clk, .rt_clk, .reset, .memory_ready,
     .boot_fault,
     .m_axil_awaddr(),
     .m_axil_awprot(),
     .m_axil_awvalid(m_axil_awvalid),
     .m_axil_awready(m_axil_awready),
     .m_axil_wdata(),
     .m_axil_wstrb(),
     .m_axil_wvalid(m_axil_wvalid),
     .m_axil_wready(m_axil_wready),
     .m_axil_bresp(2'b11),
     .m_axil_bvalid(m_axil_bvalid),
     .m_axil_bready(m_axil_bready),
     .m_axil_araddr(),
     .m_axil_arprot(),
     .m_axil_arvalid(m_axil_arvalid),
     .m_axil_arready(m_axil_arready),
     .m_axil_rdata(64'b0),
     .m_axil_rresp(2'b11),
     .m_axil_rvalid(m_axil_rvalid),
     .m_axil_rready(m_axil_rready),
     .m_axi_awaddr(core_req.aw.addr),
     .m_axi_awvalid(core_req.aw.valid),
     .m_axi_awready(core_rsp.awready),
     .m_axi_awid(core_req.aw.id),
     .m_axi_awlock(core_req.aw.lock),
     .m_axi_awcache(core_req.aw.cache),
     .m_axi_awprot(core_req.aw.prot),
     .m_axi_awlen(core_req.aw.len),
     .m_axi_awsize(core_req.aw.size),
     .m_axi_awburst(core_req.aw.burst),
     .m_axi_awqos(core_req.aw.qos),
     .m_axi_wdata(core_req.wdata),
     .m_axi_wvalid(core_req.wvalid),
     .m_axi_wready(core_rsp.wready),
     .m_axi_wid(),
     .m_axi_wlast(core_req.wlast),
     .m_axi_wstrb(core_req.wstrb),
     .m_axi_bvalid(core_rsp.bvalid),
     .m_axi_bready(core_req.bready),
     .m_axi_bid(core_rsp.bid),
     .m_axi_bresp(core_rsp.bresp),
     .m_axi_araddr(core_req.ar.addr),
     .m_axi_arvalid(core_req.ar.valid),
     .m_axi_arready(core_rsp.arready),
     .m_axi_arid(core_req.ar.id),
     .m_axi_arlock(core_req.ar.lock),
     .m_axi_arcache(core_req.ar.cache),
     .m_axi_arprot(core_req.ar.prot),
     .m_axi_arlen(core_req.ar.len),
     .m_axi_arsize(core_req.ar.size),
     .m_axi_arburst(core_req.ar.burst),
     .m_axi_arqos(core_req.ar.qos),
     .m_axi_rdata(core_rsp.rdata),
     .m_axi_rvalid(core_rsp.rvalid),
     .m_axi_rready(core_req.rready),
     .m_axi_rid(core_rsp.rid),
     .m_axi_rlast(core_rsp.rlast),
     .m_axi_rresp(core_rsp.rresp),
     .rx_data,
     .rx_valid,
     .rx_ready,
     .tx_data,
     .tx_valid,
     .tx_ready,
     .fase_fault,
     .ctrl_status);

`ifdef A7_PCIE
  assign uart_tx_o = 1'b1;
  a7_pcie_link pcie_transport
    (.clk, .board_reset, .ddr_calibrated(memory_ready), .controller_ready, .memory_idle,
     .pcie_refclk_p, .pcie_refclk_n, .pcie_perst_n,
     .pcie_rxp, .pcie_rxn, .pcie_txp, .pcie_txn,
     .isolate_mem, .reset, .transport_status,
     .rx_data, .rx_valid, .rx_ready, .tx_data, .tx_valid, .tx_ready);
`else
  cheshire_fase_uart uart_transport
    (.clk_i(clk), .rst_ni(~reset), .rxd_i(uart_rx_i), .txd_o(uart_tx_o),
     .rx_data_o(rx_data), .rx_valid_o(rx_valid), .rx_ready_i(rx_ready),
     .tx_data_i(tx_data), .tx_valid_i(tx_valid), .tx_ready_o(tx_ready));

  assign isolate_mem = 1'b0;
  assign reset = board_reset;
  assign transport_status = {8'b0, 3'b0, memory_ready, controller_ready,
                             (boot_fault | fase_fault), 2'b10};
`endif
endmodule
