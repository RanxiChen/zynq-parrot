// Fixed controller connected to the native BP run-control interface.
module a7_run #(parameter bit fsm_p = 0)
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
   , input logic uart_rx
   , output logic uart_tx
   , output logic fase_fault
   , output logic [7:0] ctrl_status
   );

  logic [7:0] rx_data, tx_data;
  logic rx_valid, rx_ready, tx_valid, tx_ready;

  a7_fase_system #(.fsm_p(fsm_p)) system (.*);
  cheshire_fase_uart uart
    (.clk_i(clk), .rst_ni(~reset), .rxd_i(uart_rx), .txd_o(uart_tx),
     .rx_data_o(rx_data), .rx_valid_o(rx_valid), .rx_ready_i(rx_ready),
     .tx_data_i(tx_data), .tx_valid_i(tx_valid), .tx_ready_o(tx_ready));
endmodule
