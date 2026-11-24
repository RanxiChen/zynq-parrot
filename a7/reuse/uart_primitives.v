module Tx(
  input        clock,
  input        reset,
  output       io_txd, // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 31:16]
  output       io_channel_ready, // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 31:16]
  input        io_channel_valid, // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 31:16]
  input  [7:0] io_channel_bits // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 31:16]
);
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_0;
  reg [31:0] _RAND_1;
  reg [31:0] _RAND_2;
`endif // RANDOMIZE_REG_INIT
  reg [10:0] shiftReg; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 39:27]
  reg [19:0] cntReg; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 40:25]
  reg [3:0] bitsReg; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 41:26]
  wire  _io_channel_ready_T = cntReg == 20'h0; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 43:33]
  wire [9:0] shift = shiftReg[10:1]; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 50:34]
  wire [10:0] _shiftReg_T_1 = {1'h1,shift}; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 51:29]
  wire [3:0] _bitsReg_T_1 = bitsReg - 4'h1; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 52:32]
  wire [10:0] _shiftReg_T_3 = {2'h3,io_channel_bits,1'h0}; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 56:52]
  wire [19:0] _cntReg_T_1 = cntReg - 20'h1; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 64:26]
  assign io_txd = shiftReg[0]; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 44:23]
  assign io_channel_ready = cntReg == 20'h0 & bitsReg == 4'h0; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 43:42]
  always @(posedge clock) begin
    if (reset) begin // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 39:27]
      shiftReg <= 11'h7ff; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 39:27]
    end else if (_io_channel_ready_T) begin // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 46:26]
      if (bitsReg != 4'h0) begin // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 49:31]
        shiftReg <= _shiftReg_T_1; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 51:22]
      end else if (io_channel_valid) begin // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 54:36]
        shiftReg <= _shiftReg_T_3; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 56:26]
      end else begin
        shiftReg <= 11'h7ff; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 59:26]
      end
    end
    if (reset) begin // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 40:25]
      cntReg <= 20'h0; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 40:25]
    end else if (_io_channel_ready_T) begin // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 46:26]
      cntReg <= 20'h6c; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 48:16]
    end else begin
      cntReg <= _cntReg_T_1; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 64:16]
    end
    if (reset) begin // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 41:26]
      bitsReg <= 4'h0; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 41:26]
    end else if (_io_channel_ready_T) begin // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 46:26]
      if (bitsReg != 4'h0) begin // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 49:31]
        bitsReg <= _bitsReg_T_1; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 52:21]
      end else if (io_channel_valid) begin // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 54:36]
        bitsReg <= 4'hb; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 57:25]
      end
    end
  end
// Register and memory initialization
`ifdef RANDOMIZE_GARBAGE_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_INVALID_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_REG_INIT
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_MEM_INIT
`define RANDOMIZE
`endif
`ifndef RANDOM
`define RANDOM $random
`endif
`ifdef RANDOMIZE_MEM_INIT
  integer initvar;
`endif
`ifndef SYNTHESIS
`ifdef FIRRTL_BEFORE_INITIAL
`FIRRTL_BEFORE_INITIAL
`endif
initial begin
  `ifdef RANDOMIZE
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      `ifdef RANDOMIZE_DELAY
        #`RANDOMIZE_DELAY begin end
      `else
        #0.002 begin end
      `endif
    `endif
`ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  shiftReg = _RAND_0[10:0];
  _RAND_1 = {1{`RANDOM}};
  cntReg = _RAND_1[19:0];
  _RAND_2 = {1{`RANDOM}};
  bitsReg = _RAND_2[3:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
module Rx(
  input        clock,
  input        reset,
  input        io_rxd, // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 69:16]
  input        io_channel_ready, // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 69:16]
  output       io_channel_valid, // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 69:16]
  output [7:0] io_channel_bits // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 69:16]
);
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_0;
  reg [31:0] _RAND_1;
  reg [31:0] _RAND_2;
  reg [31:0] _RAND_3;
  reg [31:0] _RAND_4;
  reg [31:0] _RAND_5;
`endif // RANDOMIZE_REG_INIT
  reg  rxReg_REG; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 80:32]
  reg  rxReg; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 80:24]
  reg [7:0] shiftReg; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 82:27]
  reg [19:0] cntReg; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 83:25]
  reg [3:0] bitsReg; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 84:26]
  reg  validReg; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 85:27]
  wire [19:0] _cntReg_T_1 = cntReg - 20'h1; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 88:26]
  wire [7:0] _shiftReg_T_1 = {rxReg,shiftReg[7:1]}; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 91:27]
  wire [3:0] _bitsReg_T_1 = bitsReg - 4'h1; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 92:28]
  wire  _GEN_0 = bitsReg == 4'h1 | validReg; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 94:31 95:18 85:27]
  assign io_channel_valid = validReg; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 108:22]
  assign io_channel_bits = shiftReg; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 107:21]
  always @(posedge clock) begin
    rxReg_REG <= reset | io_rxd; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 80:{32,32,32}]
    rxReg <= reset | rxReg_REG; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 80:{24,24,24}]
    if (reset) begin // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 82:27]
      shiftReg <= 8'h0; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 82:27]
    end else if (!(cntReg != 20'h0)) begin // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 87:26]
      if (bitsReg != 4'h0) begin // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 89:34]
        shiftReg <= _shiftReg_T_1; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 91:18]
      end
    end
    if (reset) begin // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 83:25]
      cntReg <= 20'h0; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 83:25]
    end else if (cntReg != 20'h0) begin // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 87:26]
      cntReg <= _cntReg_T_1; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 88:16]
    end else if (bitsReg != 4'h0) begin // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 89:34]
      cntReg <= 20'h6c; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 90:16]
    end else if (~rxReg) begin // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 97:32]
      cntReg <= 20'ha2; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 99:16]
    end
    if (reset) begin // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 84:26]
      bitsReg <= 4'h0; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 84:26]
    end else if (!(cntReg != 20'h0)) begin // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 87:26]
      if (bitsReg != 4'h0) begin // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 89:34]
        bitsReg <= _bitsReg_T_1; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 92:17]
      end else if (~rxReg) begin // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 97:32]
        bitsReg <= 4'h8; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 100:17]
      end
    end
    if (reset) begin // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 85:27]
      validReg <= 1'h0; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 85:27]
    end else if (validReg & io_channel_ready) begin // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 103:40]
      validReg <= 1'h0; // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 104:18]
    end else if (!(cntReg != 20'h0)) begin // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 87:26]
      if (bitsReg != 4'h0) begin // @[generators/riscv-boom/src/main/scala/v3/common/FasePorts.scala 89:34]
        validReg <= _GEN_0;
      end
    end
  end
// Register and memory initialization
`ifdef RANDOMIZE_GARBAGE_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_INVALID_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_REG_INIT
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_MEM_INIT
`define RANDOMIZE
`endif
`ifndef RANDOM
`define RANDOM $random
`endif
`ifdef RANDOMIZE_MEM_INIT
  integer initvar;
`endif
`ifndef SYNTHESIS
`ifdef FIRRTL_BEFORE_INITIAL
`FIRRTL_BEFORE_INITIAL
`endif
initial begin
  `ifdef RANDOMIZE
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      `ifdef RANDOMIZE_DELAY
        #`RANDOMIZE_DELAY begin end
      `else
        #0.002 begin end
      `endif
    `endif
`ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  rxReg_REG = _RAND_0[0:0];
  _RAND_1 = {1{`RANDOM}};
  rxReg = _RAND_1[0:0];
  _RAND_2 = {1{`RANDOM}};
  shiftReg = _RAND_2[7:0];
  _RAND_3 = {1{`RANDOM}};
  cntReg = _RAND_3[19:0];
  _RAND_4 = {1{`RANDOM}};
  bitsReg = _RAND_4[3:0];
  _RAND_5 = {1{`RANDOM}};
  validReg = _RAND_5[0:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
module Queue_92(
  input        clock,
  input        reset,
  output       io_enq_ready, // @[src/main/scala/chisel3/util/Decoupled.scala 278:14]
  input        io_enq_valid, // @[src/main/scala/chisel3/util/Decoupled.scala 278:14]
  input  [7:0] io_enq_bits, // @[src/main/scala/chisel3/util/Decoupled.scala 278:14]
  input        io_deq_ready, // @[src/main/scala/chisel3/util/Decoupled.scala 278:14]
  output       io_deq_valid, // @[src/main/scala/chisel3/util/Decoupled.scala 278:14]
  output [7:0] io_deq_bits // @[src/main/scala/chisel3/util/Decoupled.scala 278:14]
);
`ifdef RANDOMIZE_MEM_INIT
  reg [31:0] _RAND_0;
`endif // RANDOMIZE_MEM_INIT
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_1;
  reg [31:0] _RAND_2;
  reg [31:0] _RAND_3;
`endif // RANDOMIZE_REG_INIT
  reg [7:0] ram [0:511]; // @[src/main/scala/chisel3/util/Decoupled.scala 279:95]
  wire  ram_io_deq_bits_MPORT_en; // @[src/main/scala/chisel3/util/Decoupled.scala 279:95 316:23]
  wire [8:0] ram_io_deq_bits_MPORT_addr; // @[src/main/scala/chisel3/util/Decoupled.scala 279:95 316:23]
  wire [7:0] ram_io_deq_bits_MPORT_data; // @[src/main/scala/chisel3/util/Decoupled.scala 279:95]
  wire [7:0] ram_MPORT_data; // @[src/main/scala/chisel3/util/Decoupled.scala 279:95 292:16 293:24]
  wire [8:0] ram_MPORT_addr; // @[src/main/scala/chisel3/util/Decoupled.scala 279:95 292:16 293:8]
  wire  ram_MPORT_mask; // @[src/main/scala/chisel3/util/Decoupled.scala 279:95 292:16 293:24]
  wire  ram_MPORT_en; // @[src/main/scala/chisel3/util/Decoupled.scala 279:95 57:35]
  reg [8:0] enq_ptr_value; // @[src/main/scala/chisel3/util/Counter.scala 61:40]
  reg [8:0] deq_ptr_value; // @[src/main/scala/chisel3/util/Counter.scala 61:40]
  reg  maybe_full; // @[src/main/scala/chisel3/util/Decoupled.scala 282:27]
  wire  ptr_match = enq_ptr_value == deq_ptr_value; // @[src/main/scala/chisel3/util/Decoupled.scala 283:33]
  wire  empty = ptr_match & ~maybe_full; // @[src/main/scala/chisel3/util/Decoupled.scala 284:25]
  wire  full = ptr_match & maybe_full; // @[src/main/scala/chisel3/util/Decoupled.scala 285:24]
  wire  do_enq = io_enq_ready & io_enq_valid; // @[src/main/scala/chisel3/util/Decoupled.scala 57:35]
  wire  do_deq = io_deq_ready & io_deq_valid; // @[src/main/scala/chisel3/util/Decoupled.scala 57:35]
  wire [8:0] _value_T_1 = enq_ptr_value + 9'h1; // @[src/main/scala/chisel3/util/Counter.scala 77:24]
  wire [8:0] _value_T_3 = deq_ptr_value + 9'h1; // @[src/main/scala/chisel3/util/Counter.scala 77:24]
  assign ram_io_deq_bits_MPORT_en = 1'h1; // @[src/main/scala/chisel3/util/Decoupled.scala 316:23]
  assign ram_io_deq_bits_MPORT_addr = deq_ptr_value; // @[src/main/scala/chisel3/util/Decoupled.scala 316:23]
  assign ram_io_deq_bits_MPORT_data = ram[ram_io_deq_bits_MPORT_addr]; // @[src/main/scala/chisel3/util/Decoupled.scala 279:95]
  assign ram_MPORT_data = io_enq_bits; // @[src/main/scala/chisel3/util/Decoupled.scala 292:16 293:24]
  assign ram_MPORT_addr = enq_ptr_value; // @[src/main/scala/chisel3/util/Decoupled.scala 292:16 293:8]
  assign ram_MPORT_mask = 1'h1; // @[src/main/scala/chisel3/util/Decoupled.scala 292:16 293:24]
  assign ram_MPORT_en = io_enq_ready & io_enq_valid; // @[src/main/scala/chisel3/util/Decoupled.scala 57:35]
  assign io_enq_ready = ~full; // @[src/main/scala/chisel3/util/Decoupled.scala 309:19]
  assign io_deq_valid = ~empty; // @[src/main/scala/chisel3/util/Decoupled.scala 308:19]
  assign io_deq_bits = ram_io_deq_bits_MPORT_data; // @[src/main/scala/chisel3/util/Decoupled.scala 316:17]
  always @(posedge clock) begin
    if (ram_MPORT_en & ram_MPORT_mask) begin
      ram[ram_MPORT_addr] <= ram_MPORT_data; // @[src/main/scala/chisel3/util/Decoupled.scala 279:95]
    end
    if (reset) begin // @[src/main/scala/chisel3/util/Counter.scala 61:40]
      enq_ptr_value <= 9'h0; // @[src/main/scala/chisel3/util/Counter.scala 61:40]
    end else if (do_enq) begin // @[src/main/scala/chisel3/util/Decoupled.scala 292:16]
      enq_ptr_value <= _value_T_1; // @[src/main/scala/chisel3/util/Counter.scala 77:15]
    end
    if (reset) begin // @[src/main/scala/chisel3/util/Counter.scala 61:40]
      deq_ptr_value <= 9'h0; // @[src/main/scala/chisel3/util/Counter.scala 61:40]
    end else if (do_deq) begin // @[src/main/scala/chisel3/util/Decoupled.scala 296:16]
      deq_ptr_value <= _value_T_3; // @[src/main/scala/chisel3/util/Counter.scala 77:15]
    end
    if (reset) begin // @[src/main/scala/chisel3/util/Decoupled.scala 282:27]
      maybe_full <= 1'h0; // @[src/main/scala/chisel3/util/Decoupled.scala 282:27]
    end else if (do_enq != do_deq) begin // @[src/main/scala/chisel3/util/Decoupled.scala 299:27]
      maybe_full <= do_enq; // @[src/main/scala/chisel3/util/Decoupled.scala 300:16]
    end
  end
// Register and memory initialization
`ifdef RANDOMIZE_GARBAGE_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_INVALID_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_REG_INIT
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_MEM_INIT
`define RANDOMIZE
`endif
`ifndef RANDOM
`define RANDOM $random
`endif
`ifdef RANDOMIZE_MEM_INIT
  integer initvar;
`endif
`ifndef SYNTHESIS
`ifdef FIRRTL_BEFORE_INITIAL
`FIRRTL_BEFORE_INITIAL
`endif
initial begin
  `ifdef RANDOMIZE
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      `ifdef RANDOMIZE_DELAY
        #`RANDOMIZE_DELAY begin end
      `else
        #0.002 begin end
      `endif
    `endif
`ifdef RANDOMIZE_MEM_INIT
  _RAND_0 = {1{`RANDOM}};
  for (initvar = 0; initvar < 512; initvar = initvar+1)
    ram[initvar] = _RAND_0[7:0];
`endif // RANDOMIZE_MEM_INIT
`ifdef RANDOMIZE_REG_INIT
  _RAND_1 = {1{`RANDOM}};
  enq_ptr_value = _RAND_1[8:0];
  _RAND_2 = {1{`RANDOM}};
  deq_ptr_value = _RAND_2[8:0];
  _RAND_3 = {1{`RANDOM}};
  maybe_full = _RAND_3[0:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
module Queue_93(
  input        clock,
  input        reset,
  output       io_enq_ready, // @[src/main/scala/chisel3/util/Decoupled.scala 278:14]
  input        io_enq_valid, // @[src/main/scala/chisel3/util/Decoupled.scala 278:14]
  input  [7:0] io_enq_bits, // @[src/main/scala/chisel3/util/Decoupled.scala 278:14]
  input        io_deq_ready, // @[src/main/scala/chisel3/util/Decoupled.scala 278:14]
  output       io_deq_valid, // @[src/main/scala/chisel3/util/Decoupled.scala 278:14]
  output [7:0] io_deq_bits // @[src/main/scala/chisel3/util/Decoupled.scala 278:14]
);
`ifdef RANDOMIZE_MEM_INIT
  reg [31:0] _RAND_0;
`endif // RANDOMIZE_MEM_INIT
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_1;
  reg [31:0] _RAND_2;
  reg [31:0] _RAND_3;
`endif // RANDOMIZE_REG_INIT
  reg [7:0] ram [0:63]; // @[src/main/scala/chisel3/util/Decoupled.scala 279:95]
  wire  ram_io_deq_bits_MPORT_en; // @[src/main/scala/chisel3/util/Decoupled.scala 279:95 316:23]
  wire [5:0] ram_io_deq_bits_MPORT_addr; // @[src/main/scala/chisel3/util/Decoupled.scala 279:95 316:23]
  wire [7:0] ram_io_deq_bits_MPORT_data; // @[src/main/scala/chisel3/util/Decoupled.scala 279:95]
  wire [7:0] ram_MPORT_data; // @[src/main/scala/chisel3/util/Decoupled.scala 279:95 292:16 293:24]
  wire [5:0] ram_MPORT_addr; // @[src/main/scala/chisel3/util/Decoupled.scala 279:95 292:16 293:8]
  wire  ram_MPORT_mask; // @[src/main/scala/chisel3/util/Decoupled.scala 279:95 292:16 293:24]
  wire  ram_MPORT_en; // @[src/main/scala/chisel3/util/Decoupled.scala 279:95 57:35]
  reg [5:0] enq_ptr_value; // @[src/main/scala/chisel3/util/Counter.scala 61:40]
  reg [5:0] deq_ptr_value; // @[src/main/scala/chisel3/util/Counter.scala 61:40]
  reg  maybe_full; // @[src/main/scala/chisel3/util/Decoupled.scala 282:27]
  wire  ptr_match = enq_ptr_value == deq_ptr_value; // @[src/main/scala/chisel3/util/Decoupled.scala 283:33]
  wire  empty = ptr_match & ~maybe_full; // @[src/main/scala/chisel3/util/Decoupled.scala 284:25]
  wire  full = ptr_match & maybe_full; // @[src/main/scala/chisel3/util/Decoupled.scala 285:24]
  wire  do_enq = io_enq_ready & io_enq_valid; // @[src/main/scala/chisel3/util/Decoupled.scala 57:35]
  wire  do_deq = io_deq_ready & io_deq_valid; // @[src/main/scala/chisel3/util/Decoupled.scala 57:35]
  wire [5:0] _value_T_1 = enq_ptr_value + 6'h1; // @[src/main/scala/chisel3/util/Counter.scala 77:24]
  wire [5:0] _value_T_3 = deq_ptr_value + 6'h1; // @[src/main/scala/chisel3/util/Counter.scala 77:24]
  assign ram_io_deq_bits_MPORT_en = 1'h1; // @[src/main/scala/chisel3/util/Decoupled.scala 316:23]
  assign ram_io_deq_bits_MPORT_addr = deq_ptr_value; // @[src/main/scala/chisel3/util/Decoupled.scala 316:23]
  assign ram_io_deq_bits_MPORT_data = ram[ram_io_deq_bits_MPORT_addr]; // @[src/main/scala/chisel3/util/Decoupled.scala 279:95]
  assign ram_MPORT_data = io_enq_bits; // @[src/main/scala/chisel3/util/Decoupled.scala 292:16 293:24]
  assign ram_MPORT_addr = enq_ptr_value; // @[src/main/scala/chisel3/util/Decoupled.scala 292:16 293:8]
  assign ram_MPORT_mask = 1'h1; // @[src/main/scala/chisel3/util/Decoupled.scala 292:16 293:24]
  assign ram_MPORT_en = io_enq_ready & io_enq_valid; // @[src/main/scala/chisel3/util/Decoupled.scala 57:35]
  assign io_enq_ready = ~full; // @[src/main/scala/chisel3/util/Decoupled.scala 309:19]
  assign io_deq_valid = ~empty; // @[src/main/scala/chisel3/util/Decoupled.scala 308:19]
  assign io_deq_bits = ram_io_deq_bits_MPORT_data; // @[src/main/scala/chisel3/util/Decoupled.scala 316:17]
  always @(posedge clock) begin
    if (ram_MPORT_en & ram_MPORT_mask) begin
      ram[ram_MPORT_addr] <= ram_MPORT_data; // @[src/main/scala/chisel3/util/Decoupled.scala 279:95]
    end
    if (reset) begin // @[src/main/scala/chisel3/util/Counter.scala 61:40]
      enq_ptr_value <= 6'h0; // @[src/main/scala/chisel3/util/Counter.scala 61:40]
    end else if (do_enq) begin // @[src/main/scala/chisel3/util/Decoupled.scala 292:16]
      enq_ptr_value <= _value_T_1; // @[src/main/scala/chisel3/util/Counter.scala 77:15]
    end
    if (reset) begin // @[src/main/scala/chisel3/util/Counter.scala 61:40]
      deq_ptr_value <= 6'h0; // @[src/main/scala/chisel3/util/Counter.scala 61:40]
    end else if (do_deq) begin // @[src/main/scala/chisel3/util/Decoupled.scala 296:16]
      deq_ptr_value <= _value_T_3; // @[src/main/scala/chisel3/util/Counter.scala 77:15]
    end
    if (reset) begin // @[src/main/scala/chisel3/util/Decoupled.scala 282:27]
      maybe_full <= 1'h0; // @[src/main/scala/chisel3/util/Decoupled.scala 282:27]
    end else if (do_enq != do_deq) begin // @[src/main/scala/chisel3/util/Decoupled.scala 299:27]
      maybe_full <= do_enq; // @[src/main/scala/chisel3/util/Decoupled.scala 300:16]
    end
  end
// Register and memory initialization
`ifdef RANDOMIZE_GARBAGE_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_INVALID_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_REG_INIT
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_MEM_INIT
`define RANDOMIZE
`endif
`ifndef RANDOM
`define RANDOM $random
`endif
`ifdef RANDOMIZE_MEM_INIT
  integer initvar;
`endif
`ifndef SYNTHESIS
`ifdef FIRRTL_BEFORE_INITIAL
`FIRRTL_BEFORE_INITIAL
`endif
initial begin
  `ifdef RANDOMIZE
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      `ifdef RANDOMIZE_DELAY
        #`RANDOMIZE_DELAY begin end
      `else
        #0.002 begin end
      `endif
    `endif
`ifdef RANDOMIZE_MEM_INIT
  _RAND_0 = {1{`RANDOM}};
  for (initvar = 0; initvar < 64; initvar = initvar+1)
    ram[initvar] = _RAND_0[7:0];
`endif // RANDOMIZE_MEM_INIT
`ifdef RANDOMIZE_REG_INIT
  _RAND_1 = {1{`RANDOM}};
  enq_ptr_value = _RAND_1[5:0];
  _RAND_2 = {1{`RANDOM}};
  deq_ptr_value = _RAND_2[5:0];
  _RAND_3 = {1{`RANDOM}};
  maybe_full = _RAND_3[0:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
