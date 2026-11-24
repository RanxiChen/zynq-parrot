module a7_pcie_link
  import a7_axi_pkg::*;
  (input wire clk, board_reset, ddr_calibrated, controller_ready, memory_idle
   , output wire isolate_mem, reset
   , output wire [15:0] transport_status
   , output wire [7:0] rx_data
   , output wire rx_valid
   , input wire rx_ready
   , input wire [7:0] tx_data
   , input wire tx_valid
   , output wire tx_ready
   , input wire pcie_refclk_p, pcie_refclk_n, pcie_perst_n
   , input wire [7:0] pcie_rxp, pcie_rxn
   , output wire [7:0] pcie_txp, pcie_txn
   );

  wire link_reset, sys_clk, sys_clk_gt, pcie_aclk, pcie_axi_aresetn, pcie_cdc_resetn, fase_cdc_resetn;
  assign link_reset = ~fase_cdc_resetn;
  fase_pcie_clocks pcie_clocks
    (.refclk_p(pcie_refclk_p), .refclk_n(pcie_refclk_n), .perst_n(pcie_perst_n),
     .pcie_aclk, .fase_aclk(clk), .pcie_resetn(pcie_axi_aresetn), .fase_resetn(~board_reset),
     .sys_clk, .sys_clk_gt, .pcie_cdc_resetn, .fase_cdc_resetn);

  wire [31:0] s_axi_awaddr;
  wire [2:0] s_axi_awprot;
  wire s_axi_awvalid;
  wire s_axi_awready;
  wire [31:0] s_axi_wdata;
  wire [3:0] s_axi_wstrb;
  wire s_axi_wvalid;
  wire s_axi_wready;
  wire [1:0] s_axi_bresp;
  wire s_axi_bvalid;
  wire s_axi_bready;
  wire [31:0] s_axi_araddr;
  wire [2:0] s_axi_arprot;
  wire s_axi_arvalid;
  wire s_axi_arready;
  wire [31:0] s_axi_rdata;
  wire [1:0] s_axi_rresp;
  wire s_axi_rvalid;
  wire s_axi_rready;
  request_t reject_req;
  response_t reject_rsp;
  assign reject_req.aw.addr = '0;
  assign reject_req.aw.id = '0;
  assign reject_req.ar.addr = '0;
  assign reject_req.ar.id = '0;

  a7_pcie_mailbox bar_transport (.*);

  // The XDMA endpoint enumerates normally, but data transactions are rejected
  // in this bitstream pending a coherent attachment to the CPU memory system.
  a7_ddr_gate deny_dma
    (.clk, .reset(link_reset), .accept_new(1'b1), .upstream(reject_req),
     .reply(reject_rsp), .downstream(), .memory_reply('0), .isolated());

  kcu105_pcie_wrapper endpoint
    (.pcie_perst_n, .sys_clk, .sys_clk_gt, .pcie_aclk, .pcie_axi_aresetn,
     .soc_aclk(clk), .soc_aresetn(fase_cdc_resetn), .pcie_cdc_aresetn(pcie_cdc_resetn),
     .pcie_rxp, .pcie_rxn, .pcie_txp, .pcie_txn,
     .M_AXI_BAR_awaddr(s_axi_awaddr),
     .M_AXI_BAR_awprot(s_axi_awprot),
     .M_AXI_BAR_awvalid(s_axi_awvalid),
     .M_AXI_BAR_awready(s_axi_awready),
     .M_AXI_BAR_wdata(s_axi_wdata),
     .M_AXI_BAR_wstrb(s_axi_wstrb),
     .M_AXI_BAR_wvalid(s_axi_wvalid),
     .M_AXI_BAR_wready(s_axi_wready),
     .M_AXI_BAR_bresp(s_axi_bresp),
     .M_AXI_BAR_bvalid(s_axi_bvalid),
     .M_AXI_BAR_bready(s_axi_bready),
     .M_AXI_BAR_araddr(s_axi_araddr),
     .M_AXI_BAR_arprot(s_axi_arprot),
     .M_AXI_BAR_arvalid(s_axi_arvalid),
     .M_AXI_BAR_arready(s_axi_arready),
     .M_AXI_BAR_rdata(s_axi_rdata),
     .M_AXI_BAR_rresp(s_axi_rresp),
     .M_AXI_BAR_rvalid(s_axi_rvalid),
     .M_AXI_BAR_rready(s_axi_rready),
     .M_AXI_DMA_awaddr(),
     .M_AXI_DMA_awvalid(reject_req.aw.valid),
     .M_AXI_DMA_awready(reject_rsp.awready),
     .M_AXI_DMA_awlock(reject_req.aw.lock),
     .M_AXI_DMA_awcache(reject_req.aw.cache),
     .M_AXI_DMA_awprot(reject_req.aw.prot),
     .M_AXI_DMA_awlen(reject_req.aw.len),
     .M_AXI_DMA_awsize(reject_req.aw.size),
     .M_AXI_DMA_awburst(reject_req.aw.burst),
     .M_AXI_DMA_awqos(reject_req.aw.qos),
     .M_AXI_DMA_wdata(reject_req.wdata),
     .M_AXI_DMA_wvalid(reject_req.wvalid),
     .M_AXI_DMA_wready(reject_rsp.wready),
     .M_AXI_DMA_wlast(reject_req.wlast),
     .M_AXI_DMA_wstrb(reject_req.wstrb),
     .M_AXI_DMA_bvalid(reject_rsp.bvalid),
     .M_AXI_DMA_bready(reject_req.bready),
     .M_AXI_DMA_bresp(reject_rsp.bresp),
     .M_AXI_DMA_araddr(),
     .M_AXI_DMA_arvalid(reject_req.ar.valid),
     .M_AXI_DMA_arready(reject_rsp.arready),
     .M_AXI_DMA_arlock(reject_req.ar.lock),
     .M_AXI_DMA_arcache(reject_req.ar.cache),
     .M_AXI_DMA_arprot(reject_req.ar.prot),
     .M_AXI_DMA_arlen(reject_req.ar.len),
     .M_AXI_DMA_arsize(reject_req.ar.size),
     .M_AXI_DMA_arburst(reject_req.ar.burst),
     .M_AXI_DMA_arqos(reject_req.ar.qos),
     .M_AXI_DMA_rdata(reject_rsp.rdata),
     .M_AXI_DMA_rvalid(reject_rsp.rvalid),
     .M_AXI_DMA_rready(reject_req.rready),
     .M_AXI_DMA_rlast(reject_rsp.rlast),
     .M_AXI_DMA_rresp(reject_rsp.rresp)
    );
endmodule
