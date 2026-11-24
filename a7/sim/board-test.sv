module a7_board_test;
  timeunit 1ns;
  timeprecision 1ps;
  import a7_axi_pkg::*;
  bit clk = 0;
  always #5 clk = ~clk;
  bit board_reset = 1, link_reset = 1, valid_mem = 0;
  request_t cpu;
  response_t cpu_reply;
  request_t mem;
  response_t mem_reply;
  logic isolated;
  a7_ddr_gate ddr (.clk, .reset(board_reset), .accept_new(valid_mem),
    .upstream(cpu), .reply(cpu_reply), .downstream(mem), .memory_reply(mem_reply), .isolated);

  logic ddr_calibrated = 0, controller_ready = 0, memory_idle = 1;
  logic isolate_mem, reset;
  logic [15:0] transport_status;
  logic [7:0] rx_data, tx_data;
  logic rx_valid, rx_ready = 0, tx_valid = 0, tx_ready;
  logic [31:0] s_axi_awaddr, s_axi_wdata, s_axi_araddr, s_axi_rdata;
  logic [2:0] s_axi_awprot = 0, s_axi_arprot = 0;
  logic [3:0] s_axi_wstrb = 4'hf;
  logic s_axi_awvalid, s_axi_arvalid, s_axi_wvalid, s_axi_bready, s_axi_rready;
  logic s_axi_awready, s_axi_arready, s_axi_wready, s_axi_bvalid, s_axi_rvalid;
  logic [1:0] s_axi_bresp, s_axi_rresp;
  a7_pcie_mailbox bar (.*);

  task automatic tick;
    @(posedge clk);
    @(negedge clk);
  endtask

  task automatic check(input bit ok, input string description);
    if (!ok) $fatal(1, "%s", description);
  endtask

  task automatic bar_write(input logic [31:0] addr, payload);
    s_axi_awaddr = addr;
    s_axi_awvalid = 1;
    tick();
    s_axi_awvalid = 0;
    tick();
    s_axi_wdata = payload;
    s_axi_wvalid = 1;
    tick();
    s_axi_wvalid = 0;
    tick();
    check(s_axi_bvalid && s_axi_bresp == 0, "BAR write response");
    s_axi_bready = 1;
    tick();
    s_axi_bready = 0;
  endtask

  task automatic bar_read(input logic [31:0] addr, expected);
    s_axi_araddr = addr;
    s_axi_arvalid = 1;
    tick();
    s_axi_arvalid = 0;
    check(s_axi_rvalid && s_axi_rresp == 0 && s_axi_rdata == expected, "BAR read response");
    s_axi_rready = 1;
    tick();
    s_axi_rready = 0;
  endtask

  initial begin
    cpu = '0;
    mem_reply = '0;
    s_axi_awvalid = 0;
    s_axi_arvalid = 0;
    s_axi_wvalid = 0;
    s_axi_bready = 0;
    s_axi_rready = 0;
    repeat (5) tick();
    board_reset = 0;
    link_reset = 0;
    tick();
    cpu.aw = '{addr: 34'h0fffffff8, id: 4'd3, size: 3'd3, valid: 1'b1, default: '0};
    #1;
    check(!mem.aw.valid && !cpu_reply.awready, "DDR holds before calibration");
    valid_mem = 1;
    tick();
    check(mem.aw.valid && mem.aw.addr == 34'h07ffffff8 && mem.aw.burst == 1,
          "upper DDR offset and single-beat FIXED converted");
    valid_mem = 0;
    #1;
    check(mem.aw.valid && !isolated, "presented AW stays valid during drain");
    mem_reply.awready = 1;
    tick();
    cpu.aw.valid = 0;
    cpu.wvalid = 1;
    cpu.wlast = 1;
    cpu.wstrb = 8'h81;
    mem_reply.wready = 1;
    #1;
    check(cpu_reply.wready && mem.wvalid && mem.wstrb == 8'h81, "drain W with byte enables");
    tick();
    cpu.wvalid = 0;
    cpu.bready = 1;
    mem_reply.bvalid = 1;
    mem_reply.bid = 3;
    #1;
    check(cpu_reply.bvalid && cpu_reply.bid == 3, "accepted DDR response retains ID");
    tick();
    mem_reply.bvalid = 0;
    #1;
    check(isolated, "waited for B before reset");

    valid_mem = 1;
    cpu.ar = '{addr: 34'h100000000, id: 4'd6, len: 8'd2, size: 3'd3,
              valid: 1'b1, burst: 2'b01, default: '0};
    #1;
    check(!mem.ar.valid && cpu_reply.arready, "out-of-window read denied locally");
    tick();
    cpu.ar.valid = 0;
    repeat (2) begin
      check(cpu_reply.rvalid && cpu_reply.rresp == 3 && cpu_reply.rid == 6 &&
            !cpu_reply.rlast, "DECERR remains stable under backpressure");
      tick();
    end
    cpu.rready = 1;
    repeat (2) tick();
    check(cpu_reply.rvalid && cpu_reply.rlast, "last DECERR read beat");
    tick();
    check(isolated, "invalid read drains");
    $display("PASS DDR address, strobes, backpressure, and reset drain");

    ddr_calibrated = 1;
    controller_ready = 1;
    repeat (5) tick();
    bar_read('h0c, 'h46533333);
    bar_read('h34, 'h18);
    bar_write('h1c, 'h44332211);
    rx_ready = 1;
    for (int i = 1; i <= 4; i++) begin
      #1;
      check(rx_valid && rx_data == 8'(i * 'h11), "request byte ordering");
      tick();
    end
    rx_ready = 0;
    for (int i = 1; i <= 4; i++) begin
      tx_data = 8'(i * 'h22);
      tx_valid = 1;
      tick();
    end
    tx_valid = 0;
    bar_read('h2c, 'h88664422);
    $display("PASS BAR ABI and bidirectional four-byte packing");

    bar_write('h10, 'h55);
    memory_idle = 0;
    bar_write('h30, 'h01);
    repeat (12) begin
      tick();
      check(isolate_mem && !reset && transport_status[0], "BAR waits for AXI drain");
    end
    memory_idle = 1;
    tick();
    check(reset, "BAR held session reset after drain");
    controller_ready = 0;
    repeat (40) tick();
    check(!reset && transport_status[0], "link stays unavailable during core boot");
    controller_ready = 1;
    repeat (8) tick();
    bar_read('h04, 'h0);
    bar_read('h08, 'h0);
    bar_read('h34, 'h0118);
    $display("PASS BAR soft reset, FIFO flush, and epoch");
    $finish;
  end
endmodule
