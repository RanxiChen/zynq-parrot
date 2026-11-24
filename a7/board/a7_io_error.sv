// Unmapped CPU I/O slave. Keep address/data handshakes independent.
module a7_io_error
  (input logic clk, reset
   , input logic awvalid, wvalid, bready, arvalid, rready
   , output logic awready, wready, bvalid, arready, rvalid
   );
  logic aw_pending, w_pending;
  assign awready = ~aw_pending & ~bvalid & ~reset;
  assign wready = ~w_pending & ~bvalid & ~reset;
  assign arready = ~rvalid & ~reset;
  always_ff @(posedge clk) begin
    if (reset) begin
      aw_pending <= 0;
      w_pending <= 0;
      bvalid <= 0;
      rvalid <= 0;
    end else begin
      if (awvalid & awready) aw_pending <= 1;
      if (wvalid & wready) w_pending <= 1;
      if (aw_pending & w_pending) begin
        aw_pending <= 0;
        w_pending <= 0;
        bvalid <= 1;
      end
      if (bvalid & bready) bvalid <= 0;
      if (arvalid & arready) rvalid <= 1;
      if (rvalid & rready) rvalid <= 0;
    end
  end
endmodule
