// Load a small M-mode handoff program through the native BP configuration port.
module a7_boot
  #(parameter int unsigned START_DELAY = 16)
  (input logic clk, reset, memory_ready
   , output logic [33:0] awaddr
   , output logic awvalid
   , input logic awready
   , output logic [63:0] wdata
   , output logic wvalid
   , input logic wready
   , input logic [1:0] bresp
   , input logic bvalid
   , output logic bready
   , output logic fault
   );
  // The fixed host allocates in [0x80000000, 0x81000000).
  localparam logic [33:0] boot_base = 34'h082000000;
  logic [3:0] index;
  logic aw_sent, w_sent;
  localparam int unsigned delay_width_lp = (START_DELAY > 0) ? $clog2(START_DELAY + 1) : 1;
  localparam logic [delay_width_lp-1:0] start_delay_lp = delay_width_lp'(START_DELAY);
  logic [delay_width_lp-1:0] start_count;

  always_comb begin
    awaddr = '0;
    wdata = '0;
    case (index)
      0: begin awaddr = boot_base;      wdata = 64'h30529073_00000297; end
      1: begin awaddr = boot_base + 8;  wdata = 64'h0012d293_000012b7; end
      2: begin awaddr = boot_base + 16; wdata = 64'h340fd073_30429073; end
      3: begin awaddr = boot_base + 24; wdata = 64'h00000013_0000006f; end
      4: begin awaddr = 'h200010;      wdata = 64'(boot_base); end
      5: begin awaddr = 'h200208;      wdata = 64'd1; end
      6: begin awaddr = 'h200408;      wdata = 64'd1; end
      7: begin awaddr = 'h200608;      wdata = 64'd1; end
      8: begin awaddr = 'h200008;      wdata = 64'd0; end
      default: begin end
    endcase
  end

  wire active = memory_ready & ~reset & ~fault & (start_count == start_delay_lp) & (index < 9);
  assign awvalid = active & ~aw_sent;
  assign wvalid = active & ~w_sent;
  assign bready = active & aw_sent & w_sent;

  always_ff @(posedge clk) begin
    if (reset) begin
      index <= '0;
      start_count <= '0;
      aw_sent <= 1'b0;
      w_sent <= 1'b0;
      fault <= 1'b0;
    end else begin
      if (start_count < start_delay_lp) start_count <= start_count + 1'b1;
      if (awvalid & awready) aw_sent <= 1'b1;
      if (wvalid & wready) w_sent <= 1'b1;
      if (bvalid & bready) begin
        aw_sent <= 1'b0;
        w_sent <= 1'b0;
        index <= index + 1'b1;
        fault <= (bresp != '0);
      end
    end
  end
endmodule
