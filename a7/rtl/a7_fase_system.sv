// Fixed controller connected to the native BP run-control interface.
module a7_fase_system #(parameter bit fsm_p = 0)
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
   , input logic [7:0] rx_data
   , input logic rx_valid
   , output logic rx_ready
   , output logic [7:0] tx_data
   , output logic tx_valid
   , input logic tx_ready
   , output logic fase_fault
   , output logic [7:0] ctrl_status
   );

  logic fase_stop_fetch;
  logic fase_ext_itr;
  logic fase_regacc_rd;
  logic fase_regacc_wt;
  logic [4:0] fase_regacc_idx;
  logic [63:0] fase_regacc_wdata;
  logic [63:0] fase_regacc_rdata;
  logic fase_regacc_busy;
  logic fase_inst64;
  logic [31:0] fase_inst64_raw;
  logic fase_inst64_ready;
  logic fase_inst64_busy;
  logic fase_inited;
  logic [1:0] fase_priv;
  a7_subsystem core (.*);

  if (fsm_p) begin : g_NulCPUCtrlMP
    NulCPUCtrlMP controller
      (.clock(clk), .reset(reset)
     ,.io_cpu_0_stop_fetch(fase_stop_fetch)
     ,.io_cpu_0_ext_itr(fase_ext_itr)
     ,.io_cpu_0_regacc_rd(fase_regacc_rd)
     ,.io_cpu_0_regacc_wt(fase_regacc_wt)
     ,.io_cpu_0_regacc_idx(fase_regacc_idx)
     ,.io_cpu_0_regacc_wdata(fase_regacc_wdata)
     ,.io_cpu_0_regacc_rdata(fase_regacc_rdata)
     ,.io_cpu_0_regacc_busy(fase_regacc_busy)
     ,.io_cpu_0_inst64(fase_inst64)
     ,.io_cpu_0_inst64_raw(fase_inst64_raw)
     ,.io_cpu_0_inst64_ready(fase_inst64_ready)
     ,.io_cpu_0_inst64_busy(fase_inst64_busy)
     ,.io_cpu_0_inited(fase_inited)
     ,.io_cpu_0_priv(fase_priv)
     ,.io_cpu_0_inst64_nowait(), .io_cpu_0_inst64_flush()
     ,.io_rx_bits(rx_data), .io_rx_valid(rx_valid), .io_rx_ready(rx_ready)
     ,.io_tx_bits(tx_data), .io_tx_valid(tx_valid), .io_tx_ready(tx_ready)
     ,.io_dbg_sta(ctrl_status));
  end
  else begin : g_NulCPUCtrlMPMicrocode
    NulCPUCtrlMPMicrocode controller
      (.clock(clk), .reset(reset)
     ,.io_cpu_0_stop_fetch(fase_stop_fetch)
     ,.io_cpu_0_ext_itr(fase_ext_itr)
     ,.io_cpu_0_regacc_rd(fase_regacc_rd)
     ,.io_cpu_0_regacc_wt(fase_regacc_wt)
     ,.io_cpu_0_regacc_idx(fase_regacc_idx)
     ,.io_cpu_0_regacc_wdata(fase_regacc_wdata)
     ,.io_cpu_0_regacc_rdata(fase_regacc_rdata)
     ,.io_cpu_0_regacc_busy(fase_regacc_busy)
     ,.io_cpu_0_inst64(fase_inst64)
     ,.io_cpu_0_inst64_raw(fase_inst64_raw)
     ,.io_cpu_0_inst64_ready(fase_inst64_ready)
     ,.io_cpu_0_inst64_busy(fase_inst64_busy)
     ,.io_cpu_0_inited(fase_inited)
     ,.io_cpu_0_priv(fase_priv)
     ,.io_cpu_0_inst64_nowait(), .io_cpu_0_inst64_flush()
     ,.io_rx_bits(rx_data), .io_rx_valid(rx_valid), .io_rx_ready(rx_ready)
     ,.io_tx_bits(tx_data), .io_tx_valid(tx_valid), .io_tx_ready(tx_ready)
     ,.io_dbg_sta(ctrl_status));
  end
endmodule
