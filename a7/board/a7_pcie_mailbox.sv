// BAR mailbox and controlled reset, shared by simulation and the FPGA PCIe wrapper.
module a7_pcie_mailbox
  (input wire clk, board_reset, link_reset, ddr_calibrated, controller_ready, memory_idle
   , output wire isolate_mem, reset
   , output wire [15:0] transport_status
   , output wire [7:0] rx_data
   , output wire rx_valid
   , input wire rx_ready
   , input wire [7:0] tx_data
   , input wire tx_valid
   , output wire tx_ready
   , input wire [31:0] s_axi_awaddr
   , input wire [2:0] s_axi_awprot
   , input wire s_axi_awvalid
   , output wire s_axi_awready
   , input wire [31:0] s_axi_wdata
   , input wire [3:0] s_axi_wstrb
   , input wire s_axi_wvalid
   , output wire s_axi_wready
   , output wire [1:0] s_axi_bresp
   , output wire s_axi_bvalid
   , input wire s_axi_bready
   , input wire [31:0] s_axi_araddr
   , input wire [2:0] s_axi_arprot
   , input wire s_axi_arvalid
   , output wire s_axi_arready
   , output wire [31:0] s_axi_rdata
   , output wire [1:0] s_axi_rresp
   , output wire s_axi_rvalid
   , input wire s_axi_rready
   );
  wire soc_reset, transport_ready, isolate_dma;
  wire [1:0] command;
  wire memory_drained = isolate_mem & memory_idle;
  assign reset = board_reset | soc_reset;
  fase_stage1_reset reset_sequence
    (.clock(clk), .resetn(~board_reset), .ddr_ready(ddr_calibrated),
     .controller_ready(controller_ready), .dma_isolated(isolate_dma),
     .memory_isolated(memory_drained), .io_isolated(isolate_mem),
     .bar_command(command), .vio_command(2'b0), .isolate_dma,
     .isolate_outputs(isolate_mem), .soc_reset, .use_uart(),
     .transport_ready, .status(transport_status));

  fase_stage1_bar #(.ALLOW_LINK_SWITCH(0)) bar_regs
    (.aclk(clk), .aresetn(~link_reset),
     .s_axi_awaddr,
     .s_axi_awprot,
     .s_axi_awvalid,
     .s_axi_awready,
     .s_axi_wdata,
     .s_axi_wstrb,
     .s_axi_wvalid,
     .s_axi_wready,
     .s_axi_bresp,
     .s_axi_bvalid,
     .s_axi_bready,
     .s_axi_araddr,
     .s_axi_arprot,
     .s_axi_arvalid,
     .s_axi_arready,
     .s_axi_rdata,
     .s_axi_rresp,
     .s_axi_rvalid,
     .s_axi_rready,
     .req_bits(rx_data), .req_valid(rx_valid), .req_ready(rx_ready),
     .resp_bits(tx_data), .resp_valid(tx_valid), .resp_ready(tx_ready),
     .transport_ready, .use_uart(1'b0), .soc_reset, .status(transport_status), .command);
endmodule
