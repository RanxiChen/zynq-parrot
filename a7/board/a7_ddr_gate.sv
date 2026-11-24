package a7_axi_pkg;
  typedef struct packed {
    logic [33:0] addr;
    logic [3:0] id;
    logic [7:0] len;
    logic [2:0] size, prot;
    logic [1:0] burst;
    logic lock;
    logic [3:0] cache, qos;
    logic valid;
  } address_t;

  typedef struct packed {
    address_t aw, ar;
    logic [63:0] wdata;
    logic [7:0] wstrb;
    logic wvalid, wlast, bready, rready;
  } request_t;

  typedef struct packed {
    logic awready, arready, wready;
    logic [3:0] bid, rid;
    logic [1:0] bresp, rresp;
    logic [63:0] rdata;
    logic bvalid, rvalid, rlast;
  } response_t;
endpackage

// AXI boundary held in the static domain across a volatile processor reset.
module a7_ddr_gate
  import a7_axi_pkg::*;
  (input logic clk, reset, accept_new
   , input request_t upstream
   , output response_t reply
   , output request_t downstream
   , input response_t memory_reply
   , output logic isolated
   );

  logic [4:0] writes, reads;
  logic pending_aw, pending_ar;
  logic error_write, error_bvalid, error_read;
  logic [3:0] error_bid, error_rid;
  logic [7:0] error_rbeats;
  localparam logic [1:0] decerr = 2'b11;

  wire good_aw = (upstream.aw.addr[33:31] == 3'b001);
  wire good_ar = (upstream.ar.addr[33:31] == 3'b001);
  wire permit = accept_new & ~reset;
  wire issue_aw = (permit | pending_aw) & ~error_write & (writes != 31);
  wire issue_ar = (permit | pending_ar) & ~error_read & (reads != 31);

  // Errors are accepted after previous responses of that direction have drained.
  wire start_error_w = issue_aw & ~good_aw & (writes == 0) & upstream.aw.valid;
  wire start_error_r = issue_ar & ~good_ar & (reads == 0) & upstream.ar.valid;

  always_comb begin
    downstream = upstream;
    downstream.aw.addr = {3'b0, upstream.aw.addr[30:0]};
    downstream.ar.addr = {3'b0, upstream.ar.addr[30:0]};
    if (upstream.aw.len == 0 && upstream.aw.burst == 0) downstream.aw.burst = 2'b01;
    if (upstream.ar.len == 0 && upstream.ar.burst == 0) downstream.ar.burst = 2'b01;
    downstream.aw.valid = upstream.aw.valid & good_aw & issue_aw;
    downstream.ar.valid = upstream.ar.valid & good_ar & issue_ar;
    downstream.wvalid = upstream.wvalid & (writes != 0) & ~reset;
    downstream.bready = upstream.bready & ~error_write & ~reset;
    downstream.rready = upstream.rready & ~error_read & ~reset;

    reply = memory_reply;
    reply.awready = issue_aw & (good_aw ? memory_reply.awready : (writes == 0));
    reply.arready = issue_ar & (good_ar ? memory_reply.arready : (reads == 0));
    reply.wready = ~reset & (error_write ? ~error_bvalid : ((writes != 0) & memory_reply.wready));
    if (error_write) begin
      reply.bid = error_bid;
      reply.bvalid = error_bvalid;
      reply.bresp = decerr;
    end
    if (error_read) begin
      reply.rid = error_rid;
      reply.rvalid = 1'b1;
      reply.rlast = (error_rbeats == 0);
      reply.rdata = '0;
      reply.rresp = decerr;
    end
  end

  wire aw_handshake = downstream.aw.valid & memory_reply.awready;
  wire ar_handshake = downstream.ar.valid & memory_reply.arready;
  wire b_handshake = downstream.bready & memory_reply.bvalid;
  wire r_end = downstream.rready & memory_reply.rvalid & memory_reply.rlast;
  assign isolated = (writes == 0) & (reads == 0) & ~error_write & ~error_read & ~pending_aw & ~pending_ar;

  always_ff @(posedge clk) begin
    if (reset) begin
      writes <= '0;
      reads <= '0;
      pending_aw <= 0;
      pending_ar <= 0;
      error_write <= 0;
      error_bvalid <= 0;
      error_read <= 0;
      error_bid <= '0;
      error_rid <= '0;
      error_rbeats <= '0;
    end else begin
      pending_aw <= downstream.aw.valid & ~memory_reply.awready;
      pending_ar <= downstream.ar.valid & ~memory_reply.arready;
      writes <= writes + 5'(aw_handshake) - 5'(b_handshake);
      reads <= reads + 5'(ar_handshake) - 5'(r_end);
      if (start_error_w) begin
        error_write <= 1'b1;
        error_bid <= upstream.aw.id;
      end
      if (error_write & upstream.wvalid & reply.wready & upstream.wlast)
        error_bvalid <= 1'b1;
      if (error_bvalid & upstream.bready) begin
        error_bvalid <= 0;
        error_write <= 0;
      end
      if (start_error_r) begin
        error_read <= 1'b1;
        error_rid <= upstream.ar.id;
        error_rbeats <= upstream.ar.len;
      end
      if (error_read & upstream.rready) begin
        if (error_rbeats == 0) error_read <= 0;
        else error_rbeats <= error_rbeats - 1'b1;
      end
    end
  end
endmodule
