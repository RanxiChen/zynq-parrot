// Native ZynqParrot processor subsystem with an independent cold-boot sequencer.
module a7_subsystem
  (input logic clk, rt_clk, reset, memory_ready
   , output logic boot_fault
   , output logic [33:0]    m_axil_awaddr
   , output logic [2:0]                              m_axil_awprot
   , output logic m_axil_awvalid
   , input logic m_axil_awready
   , output logic [63:0]    m_axil_wdata
   , output logic [7:0]   m_axil_wstrb
   , output logic m_axil_wvalid
   , input logic m_axil_wready
   , input logic [1:0]                               m_axil_bresp
   , input logic m_axil_bvalid
   , output logic m_axil_bready
   , output logic [33:0]    m_axil_araddr
   , output logic [2:0]                              m_axil_arprot
   , output logic m_axil_arvalid
   , input logic m_axil_arready
   , input logic [63:0]           m_axil_rdata
   , input logic [1:0]                               m_axil_rresp
   , input logic m_axil_rvalid
   , output logic m_axil_rready
   , output logic [33:0]       m_axi_awaddr
   , output logic m_axi_awvalid
   , input logic m_axi_awready
   , output logic [3:0]         m_axi_awid
   , output logic m_axi_awlock
   , output logic [3:0]                        m_axi_awcache
   , output logic [2:0]                        m_axi_awprot
   , output logic [7:0]                        m_axi_awlen
   , output logic [2:0]                        m_axi_awsize
   , output logic [1:0]                        m_axi_awburst
   , output logic [3:0]                        m_axi_awqos
   , output logic [63:0]       m_axi_wdata
   , output logic m_axi_wvalid
   , input logic m_axi_wready
   , output logic [3:0]         m_axi_wid
   , output logic m_axi_wlast
   , output logic [7:0]      m_axi_wstrb
   , input logic m_axi_bvalid
   , output logic m_axi_bready
   , input logic [3:0]                m_axi_bid
   , input logic [1:0]                               m_axi_bresp
   , output logic [33:0]       m_axi_araddr
   , output logic m_axi_arvalid
   , input logic m_axi_arready
   , output logic [3:0]         m_axi_arid
   , output logic m_axi_arlock
   , output logic [3:0]                        m_axi_arcache
   , output logic [2:0]                        m_axi_arprot
   , output logic [7:0]                        m_axi_arlen
   , output logic [2:0]                        m_axi_arsize
   , output logic [1:0]                        m_axi_arburst
   , output logic [3:0]                        m_axi_arqos
   , input logic [63:0]              m_axi_rdata
   , input logic m_axi_rvalid
   , output logic m_axi_rready
   , input logic [3:0]                m_axi_rid
   , input logic m_axi_rlast
   , input logic [1:0]                               m_axi_rresp
   , input logic fase_stop_fetch
   , input logic fase_ext_itr
   , input logic fase_regacc_rd
   , input logic fase_regacc_wt
   , input logic [4:0] fase_regacc_idx
   , input logic [63:0] fase_regacc_wdata
   , output logic [63:0] fase_regacc_rdata
   , output logic fase_regacc_busy
   , input logic fase_inst64
   , input logic [31:0] fase_inst64_raw
   , output logic fase_inst64_ready
   , output logic fase_inst64_busy
   , output logic fase_inited
   , output logic [1:0] fase_priv
   , output logic fase_fault
   );

  logic [33:0]           s_axil_awaddr;
  logic s_axil_awvalid;
  logic s_axil_awready;
  logic [63:0]           s_axil_wdata;
  logic s_axil_wvalid;
  logic s_axil_wready;
  logic [1:0]                              s_axil_bresp;
  logic s_axil_bvalid;
  logic s_axil_bready;

  a7_boot boot
    (.clk, .reset, .memory_ready,
     .awaddr(s_axil_awaddr), .awvalid(s_axil_awvalid), .awready(s_axil_awready),
     .wdata(s_axil_wdata), .wvalid(s_axil_wvalid), .wready(s_axil_wready),
     .bresp(s_axil_bresp), .bvalid(s_axil_bvalid), .bready(s_axil_bready), .fault(boot_fault));

  bp_axi_top
    #(.bp_params_p(bp_common_pkg::e_bp_unicore_zynqparrot_cfg),
      .axi_addr_width_p(34), .axi_data_width_p(64), .axi_id_width_p(4),
      .m_axil_addr_width_p(34), .m_axil_data_width_p(64),
      .s_axil_addr_width_p(34), .s_axil_data_width_p(64))
    core (
     .axi_clk_i(clk),
     .core_clk_i(clk),
     .rt_clk_i(rt_clk),
     .async_reset_i(reset),
     .m_axil_awaddr_o(m_axil_awaddr),
     .m_axil_awprot_o(m_axil_awprot),
     .m_axil_awvalid_o(m_axil_awvalid),
     .m_axil_awready_i(m_axil_awready),
     .m_axil_wdata_o(m_axil_wdata),
     .m_axil_wstrb_o(m_axil_wstrb),
     .m_axil_wvalid_o(m_axil_wvalid),
     .m_axil_wready_i(m_axil_wready),
     .m_axil_bresp_i(m_axil_bresp),
     .m_axil_bvalid_i(m_axil_bvalid),
     .m_axil_bready_o(m_axil_bready),
     .m_axil_araddr_o(m_axil_araddr),
     .m_axil_arprot_o(m_axil_arprot),
     .m_axil_arvalid_o(m_axil_arvalid),
     .m_axil_arready_i(m_axil_arready),
     .m_axil_rdata_i(m_axil_rdata),
     .m_axil_rresp_i(m_axil_rresp),
     .m_axil_rvalid_i(m_axil_rvalid),
     .m_axil_rready_o(m_axil_rready),
     .s_axil_awaddr_i(s_axil_awaddr),
     .s_axil_awprot_i('0),
     .s_axil_awvalid_i(s_axil_awvalid),
     .s_axil_awready_o(s_axil_awready),
     .s_axil_wdata_i(s_axil_wdata),
     .s_axil_wstrb_i(8'hff),
     .s_axil_wvalid_i(s_axil_wvalid),
     .s_axil_wready_o(s_axil_wready),
     .s_axil_bresp_o(s_axil_bresp),
     .s_axil_bvalid_o(s_axil_bvalid),
     .s_axil_bready_i(s_axil_bready),
     .s_axil_araddr_i('0),
     .s_axil_arprot_i('0),
     .s_axil_arvalid_i('0),
     .s_axil_arready_o(),
     .s_axil_rdata_o(),
     .s_axil_rresp_o(),
     .s_axil_rvalid_o(),
     .s_axil_rready_i(1'b1),
     .m_axi_awaddr_o(m_axi_awaddr),
     .m_axi_awvalid_o(m_axi_awvalid),
     .m_axi_awready_i(m_axi_awready),
     .m_axi_awid_o(m_axi_awid),
     .m_axi_awlock_o(m_axi_awlock),
     .m_axi_awcache_o(m_axi_awcache),
     .m_axi_awprot_o(m_axi_awprot),
     .m_axi_awlen_o(m_axi_awlen),
     .m_axi_awsize_o(m_axi_awsize),
     .m_axi_awburst_o(m_axi_awburst),
     .m_axi_awqos_o(m_axi_awqos),
     .m_axi_wdata_o(m_axi_wdata),
     .m_axi_wvalid_o(m_axi_wvalid),
     .m_axi_wready_i(m_axi_wready),
     .m_axi_wid_o(m_axi_wid),
     .m_axi_wlast_o(m_axi_wlast),
     .m_axi_wstrb_o(m_axi_wstrb),
     .m_axi_bvalid_i(m_axi_bvalid),
     .m_axi_bready_o(m_axi_bready),
     .m_axi_bid_i(m_axi_bid),
     .m_axi_bresp_i(m_axi_bresp),
     .m_axi_araddr_o(m_axi_araddr),
     .m_axi_arvalid_o(m_axi_arvalid),
     .m_axi_arready_i(m_axi_arready),
     .m_axi_arid_o(m_axi_arid),
     .m_axi_arlock_o(m_axi_arlock),
     .m_axi_arcache_o(m_axi_arcache),
     .m_axi_arprot_o(m_axi_arprot),
     .m_axi_arlen_o(m_axi_arlen),
     .m_axi_arsize_o(m_axi_arsize),
     .m_axi_arburst_o(m_axi_arburst),
     .m_axi_arqos_o(m_axi_arqos),
     .m_axi_rdata_i(m_axi_rdata),
     .m_axi_rvalid_i(m_axi_rvalid),
     .m_axi_rready_o(m_axi_rready),
     .m_axi_rid_i(m_axi_rid),
     .m_axi_rlast_i(m_axi_rlast),
     .m_axi_rresp_i(m_axi_rresp),
     .fase_stop_fetch_i(fase_stop_fetch),
     .fase_ext_itr_i(fase_ext_itr),
     .fase_regacc_rd_i(fase_regacc_rd),
     .fase_regacc_wt_i(fase_regacc_wt),
     .fase_regacc_idx_i(fase_regacc_idx),
     .fase_regacc_wdata_i(fase_regacc_wdata),
     .fase_regacc_rdata_o(fase_regacc_rdata),
     .fase_regacc_busy_o(fase_regacc_busy),
     .fase_inst64_i(fase_inst64),
     .fase_inst64_raw_i(fase_inst64_raw),
     .fase_inst64_ready_o(fase_inst64_ready),
     .fase_inst64_busy_o(fase_inst64_busy),
     .fase_inited_o(fase_inited),
     .fase_priv_o(fase_priv),
     .fase_fault_o(fase_fault)
    );
endmodule
