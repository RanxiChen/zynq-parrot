// UART physical layer and byte queues for the existing 50 MHz / 460800 link.
module cheshire_fase_uart (
  input logic clk_i, rst_ni,
  input logic rxd_i,
  output logic txd_o,
  output logic [7:0] rx_data_o,
  output logic rx_valid_o,
  input logic rx_ready_i,
  input logic [7:0] tx_data_i,
  input logic tx_valid_i,
  output logic tx_ready_o
);
  (* ASYNC_REG = "TRUE" *) logic fase_rx_meta_q, fase_rx_sync_q;
  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) {fase_rx_sync_q, fase_rx_meta_q} <= '1;
    else {fase_rx_sync_q, fase_rx_meta_q} <= {fase_rx_meta_q, rxd_i};
  end

  logic [7:0] rx_byte, tx_byte;
  logic rx_valid, rx_ready, tx_valid, tx_ready;
  wire reset = !rst_ni;
  Rx i_rx (.clock(clk_i), .reset, .io_rxd(fase_rx_sync_q),
           .io_channel_ready(rx_ready), .io_channel_valid(rx_valid), .io_channel_bits(rx_byte));
  Tx i_tx (.clock(clk_i), .reset, .io_txd(txd_o),
           .io_channel_ready(tx_ready), .io_channel_valid(tx_valid), .io_channel_bits(tx_byte));
  Queue_92 i_rx_queue (.clock(clk_i), .reset,
      .io_enq_ready(rx_ready), .io_enq_valid(rx_valid), .io_enq_bits(rx_byte),
      .io_deq_ready(rx_ready_i), .io_deq_valid(rx_valid_o), .io_deq_bits(rx_data_o));
  Queue_93 i_tx_queue (.clock(clk_i), .reset,
      .io_enq_ready(tx_ready_o), .io_enq_valid(tx_valid_i), .io_enq_bits(tx_data_i),
      .io_deq_ready(tx_ready), .io_deq_valid(tx_valid), .io_deq_bits(tx_byte));
endmodule
