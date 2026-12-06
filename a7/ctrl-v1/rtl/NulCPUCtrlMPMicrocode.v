module NulCPUCtrlMPMicrocode(
  input         clock,
  input         reset,
  input         io_cpu_0_inited, // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 66:14]
  input  [1:0]  io_cpu_0_priv, // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 66:14]
  output        io_cpu_0_ext_itr, // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 66:14]
  output        io_cpu_0_stop_fetch, // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 66:14]
  output        io_cpu_0_regacc_rd, // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 66:14]
  output        io_cpu_0_regacc_wt, // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 66:14]
  output [4:0]  io_cpu_0_regacc_idx, // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 66:14]
  output [63:0] io_cpu_0_regacc_wdata, // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 66:14]
  input  [63:0] io_cpu_0_regacc_rdata, // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 66:14]
  input         io_cpu_0_regacc_busy, // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 66:14]
  output        io_cpu_0_inst64, // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 66:14]
  output [31:0] io_cpu_0_inst64_raw, // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 66:14]
  output        io_cpu_0_inst64_nowait, // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 66:14]
  input         io_cpu_0_inst64_ready, // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 66:14]
  output        io_cpu_0_inst64_flush, // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 66:14]
  input         io_cpu_0_inst64_busy, // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 66:14]
  input         io_tx_ready, // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 66:14]
  output        io_tx_valid, // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 66:14]
  output [7:0]  io_tx_bits, // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 66:14]
  output        io_rx_ready, // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 66:14]
  input         io_rx_valid, // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 66:14]
  input  [7:0]  io_rx_bits, // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 66:14]
  output [7:0]  io_dbg_sta // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 66:14]
);
`ifdef RANDOMIZE_MEM_INIT
  reg [31:0] _RAND_1;
  reg [31:0] _RAND_3;
  reg [31:0] _RAND_5;
  reg [31:0] _RAND_7;
  reg [31:0] _RAND_9;
  reg [31:0] _RAND_11;
  reg [31:0] _RAND_13;
  reg [31:0] _RAND_15;
`endif // RANDOMIZE_MEM_INIT
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_0;
  reg [31:0] _RAND_2;
  reg [31:0] _RAND_4;
  reg [31:0] _RAND_6;
  reg [31:0] _RAND_8;
  reg [31:0] _RAND_10;
  reg [31:0] _RAND_12;
  reg [31:0] _RAND_14;
  reg [31:0] _RAND_16;
  reg [31:0] _RAND_17;
  reg [63:0] _RAND_18;
  reg [63:0] _RAND_19;
  reg [31:0] _RAND_20;
  reg [31:0] _RAND_21;
  reg [31:0] _RAND_22;
  reg [31:0] _RAND_23;
  reg [31:0] _RAND_24;
  reg [31:0] _RAND_25;
  reg [31:0] _RAND_26;
  reg [31:0] _RAND_27;
  reg [31:0] _RAND_28;
  reg [31:0] _RAND_29;
  reg [31:0] _RAND_30;
  reg [31:0] _RAND_31;
  reg [31:0] _RAND_32;
  reg [31:0] _RAND_33;
  reg [31:0] _RAND_34;
  reg [31:0] _RAND_35;
  reg [31:0] _RAND_36;
  reg [31:0] _RAND_37;
  reg [31:0] _RAND_38;
  reg [31:0] _RAND_39;
  reg [31:0] _RAND_40;
  reg [31:0] _RAND_41;
  reg [31:0] _RAND_42;
  reg [31:0] _RAND_43;
  reg [31:0] _RAND_44;
  reg [31:0] _RAND_45;
  reg [31:0] _RAND_46;
  reg [31:0] _RAND_47;
  reg [31:0] _RAND_48;
  reg [31:0] _RAND_49;
  reg [31:0] _RAND_50;
  reg [31:0] _RAND_51;
  reg [31:0] _RAND_52;
  reg [31:0] _RAND_53;
  reg [31:0] _RAND_54;
  reg [31:0] _RAND_55;
  reg [31:0] _RAND_56;
  reg [31:0] _RAND_57;
  reg [31:0] _RAND_58;
  reg [31:0] _RAND_59;
  reg [31:0] _RAND_60;
  reg [31:0] _RAND_61;
  reg [63:0] _RAND_62;
  reg [63:0] _RAND_63;
  reg [63:0] _RAND_64;
  reg [63:0] _RAND_65;
  reg [63:0] _RAND_66;
  reg [63:0] _RAND_67;
  reg [63:0] _RAND_68;
  reg [63:0] _RAND_69;
  reg [63:0] _RAND_70;
  reg [31:0] _RAND_71;
`endif // RANDOMIZE_REG_INIT
  reg [38:0] ctrl_rom [0:255]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 124:29]
  wire  ctrl_rom_ctrl_content_en; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 124:{29,29} 130:{35,35}]
  reg [7:0] ctrl_rom_ctrl_content_addr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 124:29]
  wire [38:0] ctrl_rom_ctrl_content_data; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 124:29]
  reg [7:0] page_mem_0 [0:63]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  wire  page_mem_0_pageReadData_en; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 646:21 647:20]
  reg [5:0] page_mem_0_pageReadData_addr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  wire [7:0] page_mem_0_pageReadData_data; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  wire [7:0] page_mem_0_MPORT_data; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 253:19]
  wire [5:0] page_mem_0_MPORT_addr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 252:22]
  wire  page_mem_0_MPORT_mask; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 254:19]
  wire  page_mem_0_MPORT_en; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 251:27]
  reg [7:0] page_mem_1 [0:63]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  wire  page_mem_1_pageReadData_en; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 646:21 647:20]
  reg [5:0] page_mem_1_pageReadData_addr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  wire [7:0] page_mem_1_pageReadData_data; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  wire [7:0] page_mem_1_MPORT_data; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 253:19]
  wire [5:0] page_mem_1_MPORT_addr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 252:22]
  wire  page_mem_1_MPORT_mask; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 254:19]
  wire  page_mem_1_MPORT_en; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 251:27]
  reg [7:0] page_mem_2 [0:63]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  wire  page_mem_2_pageReadData_en; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 646:21 647:20]
  reg [5:0] page_mem_2_pageReadData_addr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  wire [7:0] page_mem_2_pageReadData_data; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  wire [7:0] page_mem_2_MPORT_data; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 253:19]
  wire [5:0] page_mem_2_MPORT_addr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 252:22]
  wire  page_mem_2_MPORT_mask; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 254:19]
  wire  page_mem_2_MPORT_en; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 251:27]
  reg [7:0] page_mem_3 [0:63]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  wire  page_mem_3_pageReadData_en; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 646:21 647:20]
  reg [5:0] page_mem_3_pageReadData_addr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  wire [7:0] page_mem_3_pageReadData_data; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  wire [7:0] page_mem_3_MPORT_data; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 253:19]
  wire [5:0] page_mem_3_MPORT_addr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 252:22]
  wire  page_mem_3_MPORT_mask; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 254:19]
  wire  page_mem_3_MPORT_en; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 251:27]
  reg [7:0] page_mem_4 [0:63]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  wire  page_mem_4_pageReadData_en; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 646:21 647:20]
  reg [5:0] page_mem_4_pageReadData_addr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  wire [7:0] page_mem_4_pageReadData_data; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  wire [7:0] page_mem_4_MPORT_data; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 253:19]
  wire [5:0] page_mem_4_MPORT_addr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 252:22]
  wire  page_mem_4_MPORT_mask; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 254:19]
  wire  page_mem_4_MPORT_en; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 251:27]
  reg [7:0] page_mem_5 [0:63]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  wire  page_mem_5_pageReadData_en; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 646:21 647:20]
  reg [5:0] page_mem_5_pageReadData_addr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  wire [7:0] page_mem_5_pageReadData_data; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  wire [7:0] page_mem_5_MPORT_data; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 253:19]
  wire [5:0] page_mem_5_MPORT_addr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 252:22]
  wire  page_mem_5_MPORT_mask; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 254:19]
  wire  page_mem_5_MPORT_en; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 251:27]
  reg [7:0] page_mem_6 [0:63]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  wire  page_mem_6_pageReadData_en; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 646:21 647:20]
  reg [5:0] page_mem_6_pageReadData_addr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  wire [7:0] page_mem_6_pageReadData_data; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  wire [7:0] page_mem_6_MPORT_data; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 253:19]
  wire [5:0] page_mem_6_MPORT_addr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 252:22]
  wire  page_mem_6_MPORT_mask; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 254:19]
  wire  page_mem_6_MPORT_en; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 251:27]
  reg [7:0] page_mem_7 [0:63]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  wire  page_mem_7_pageReadData_en; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 646:21 647:20]
  reg [5:0] page_mem_7_pageReadData_addr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  wire [7:0] page_mem_7_pageReadData_data; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  wire [7:0] page_mem_7_MPORT_data; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 253:19]
  wire [5:0] page_mem_7_MPORT_addr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 252:22]
  wire  page_mem_7_MPORT_mask; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 254:19]
  wire  page_mem_7_MPORT_en; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29 251:27]
  reg [1:0] cpu_state; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 87:26]
  reg [63:0] global_clk; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 88:27]
  reg [63:0] user_clk; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 89:25]
  wire [63:0] _global_clk_T_1 = global_clk + 64'h1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 90:28]
  wire [63:0] _user_clk_T_1 = user_clk + 64'h1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 92:26]
  reg  event_pending; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 95:30]
  reg [1:0] last_priv; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 96:26]
  wire  left_user = last_priv == 2'h0 & io_cpu_0_priv != 2'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 97:37]
  wire  _GEN_1 = left_user & cpu_state == 2'h3 | event_pending; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 98:63 99:19 95:30]
  wire [1:0] _GEN_2 = left_user & cpu_state == 2'h3 ? 2'h2 : cpu_state; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 100:15 87:26 98:63]
  wire  _io_cpu_0_stop_fetch_T = cpu_state == 2'h2; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 102:31]
  wire  _io_cpu_0_stop_fetch_T_1 = cpu_state == 2'h1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 103:15]
  wire  _io_cpu_0_stop_fetch_T_2 = cpu_state == 2'h2 | _io_cpu_0_stop_fetch_T_1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 102:61]
  reg [4:0] state; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 108:22]
  reg [4:0] trans_bytes; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 109:28]
  reg [3:0] trans_pos; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 110:26]
  reg [4:0] state_register; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 114:31]
  reg [5:0] errno; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 115:22]
  reg  initialized; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 116:28]
  wire  errored = state == 5'hb; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 117:24]
  wire [1:0] io_dbg_sta_hi = {initialized,errored}; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 118:20]
  reg [4:0] opcode; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 119:23]
  reg [2:0] opoff; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 120:22]
  reg [7:0] oparg_2; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
  reg [7:0] oparg_3; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
  reg [7:0] oparg_4; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
  reg [7:0] oparg_5; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
  reg [7:0] oparg_6; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
  reg [7:0] oparg_7; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
  reg [7:0] oparg_8; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
  reg [7:0] oparg_9; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
  reg [7:0] oparg_10; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
  reg [7:0] oparg_11; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
  reg [7:0] oparg_12; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
  reg [7:0] oparg_13; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
  reg [7:0] oparg_14; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
  reg [7:0] oparg_15; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
  reg [7:0] retarg_0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
  reg [7:0] retarg_1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
  reg [7:0] retarg_2; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
  reg [7:0] retarg_3; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
  reg [7:0] retarg_4; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
  reg [7:0] retarg_5; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
  reg [7:0] retarg_6; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
  reg [7:0] retarg_7; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
  reg [7:0] retarg_8; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
  reg [7:0] retarg_9; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
  reg [7:0] retarg_10; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
  reg [7:0] retarg_11; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
  reg [7:0] retarg_12; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
  reg [7:0] retarg_13; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
  wire  _T_105 = state == 5'h8; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 540:14]
  wire  _T_104 = state == 5'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 536:14]
  wire  _T_96 = state == 5'h5; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 499:14]
  wire  ctrl_regacc_wt = ctrl_rom_ctrl_content_data[36]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 136:36]
  wire  ctrl_regacc_rd = ctrl_rom_ctrl_content_data[37]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 135:36]
  wire  _will_next_T = ~io_cpu_0_regacc_busy; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 490:20]
  wire  ctrl_inst64 = ctrl_rom_ctrl_content_data[35]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 137:33]
  wire  ctrl_inst64_flush = ctrl_rom_ctrl_content_data[33]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 139:39]
  reg [5:0] cnt_run; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 151:24]
  wire  postMret = state_register == 5'h4 & cnt_run == 6'h10; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 446:66]
  wire  _GEN_487 = ctrl_inst64_flush ? ~io_cpu_0_inst64_busy | postMret : 1'h1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 493:34 494:17 496:17]
  wire  _GEN_488 = ctrl_inst64 ? io_cpu_0_inst64_ready : _GEN_487; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 491:28 492:17]
  wire  _GEN_489 = ctrl_regacc_wt | ctrl_regacc_rd ? ~io_cpu_0_regacc_busy : _GEN_488; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 489:43 490:17]
  wire  will_next = _T_96 & _GEN_489; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 195:30 488:53]
  wire  _jump_tap_T_1 = cnt_run == 6'h1d; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 455:29]
  wire  _GEN_469 = 5'hd == state_register & _jump_tap_T_1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 447:27 460:18 441:29]
  wire  _GEN_472 = 5'hb == state_register ? cnt_run == 6'h1d : _GEN_469; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 447:27 455:18]
  wire  jump_tap = 5'hc == state_register ? cnt_run == 6'he : _GEN_472; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 447:27 450:18]
  reg [7:0] pg_loop_cnt; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 156:28]
  reg [6:0] page_ptr_in_rw; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 162:31]
  wire  _jump_condition_T_1 = page_ptr_in_rw != 7'h40; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 456:42]
  wire  _GEN_470 = 5'hd == state_register & _jump_condition_T_1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 447:27 461:24 442:35]
  wire  _GEN_473 = 5'hb == state_register ? page_ptr_in_rw != 7'h40 : _GEN_470; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 447:27 456:24]
  wire  jump_condition = 5'hc == state_register ? pg_loop_cnt != 8'h3f : _GEN_473; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 447:27 451:24]
  reg [7:0] ctrl_base_addr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 131:31]
  wire [5:0] _GEN_468 = 5'hd == state_register ? 6'ha : 6'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 447:27 459:19 443:30]
  wire [5:0] _GEN_471 = 5'hb == state_register ? 6'hb : _GEN_468; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 447:27 454:19]
  wire [5:0] cnt_rerun = 5'hc == state_register ? 6'h4 : _GEN_471; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 447:27 449:19]
  wire [7:0] _GEN_655 = {{2'd0}, cnt_rerun}; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 505:38]
  wire [7:0] _ctrl_ptr_T_5 = ctrl_base_addr + _GEN_655; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 505:38]
  wire [7:0] _GEN_656 = {{2'd0}, cnt_run}; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 512:38]
  wire [7:0] _ctrl_ptr_T_7 = ctrl_base_addr + _GEN_656; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 512:38]
  wire [7:0] _ctrl_ptr_T_9 = _ctrl_ptr_T_7 + 8'h1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 512:48]
  wire [7:0] _GEN_658 = {{7'd0}, will_next}; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 500:42]
  wire [7:0] _ctrl_ptr_T_3 = _ctrl_ptr_T_7 + _GEN_658; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 500:42]
  wire [7:0] _GEN_495 = ~jump_condition ? _ctrl_ptr_T_9 : _ctrl_ptr_T_3; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 500:14 510:36 512:20]
  wire [7:0] _GEN_499 = jump_condition ? _ctrl_ptr_T_5 : _GEN_495; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 504:29 505:20]
  wire [7:0] _GEN_503 = jump_tap ? _GEN_499 : _ctrl_ptr_T_3; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 500:14 503:21]
  wire [7:0] _GEN_508 = will_next ? _GEN_503 : _ctrl_ptr_T_3; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 500:14 501:20]
  wire  _T_53 = state == 5'h3; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 277:14]
  wire [7:0] _GEN_19 = _T_105 & event_pending ? 8'h8 : 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 175:77 182:14 129:29]
  wire [7:0] _GEN_185 = _io_cpu_0_stop_fetch_T_1 | _io_cpu_0_stop_fetch_T ? 8'h4b : _GEN_19; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 297:99 302:20]
  wire [7:0] _GEN_190 = 5'he == opcode ? 8'hd6 : _GEN_19; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 384:18]
  wire [7:0] _GEN_196 = 5'h14 == opcode ? 8'h6e : _GEN_190; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 377:18]
  wire [7:0] _GEN_202 = 5'hc == opcode ? 8'had : _GEN_196; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 369:18]
  wire [7:0] _GEN_208 = 5'h1e == opcode ? 8'h30 : _GEN_202; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 362:18]
  wire [7:0] _GEN_222 = 5'h11 == opcode ? _GEN_19 : _GEN_208; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [7:0] _GEN_236 = 5'h10 == opcode ? _GEN_19 : _GEN_222; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [7:0] _GEN_242 = 5'hb == opcode ? 8'h65 : _GEN_236; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 345:18]
  wire [7:0] _GEN_256 = 5'ha == opcode ? 8'h5c : _GEN_242; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 338:18]
  wire [7:0] _GEN_270 = 5'h9 == opcode ? 8'h45 : _GEN_256; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 331:18]
  wire [7:0] _GEN_284 = 5'h8 == opcode ? 8'h3f : _GEN_270; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 324:18]
  wire [7:0] _GEN_298 = 5'h7 == opcode ? 8'h3d : _GEN_284; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 317:18]
  wire [7:0] _GEN_312 = 5'h5 == opcode ? 8'h32 : _GEN_298; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 310:18]
  wire [7:0] _GEN_326 = 5'h4 == opcode ? _GEN_185 : _GEN_312; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [7:0] _GEN_339 = 5'h3 == opcode ? 8'h2b : _GEN_326; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 293:18]
  wire [7:0] _GEN_355 = 5'h1 == opcode ? _GEN_19 : _GEN_339; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [7:0] _GEN_371 = 5'h0 == opcode ? _GEN_19 : _GEN_355; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [7:0] _GEN_389 = state == 5'h3 ? _GEN_371 : _GEN_19; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 277:56]
  wire [7:0] _GEN_511 = state == 5'h5 ? _GEN_508 : _GEN_389; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 499:53]
  wire [7:0] _GEN_524 = state == 5'h0 ? 8'h0 : _GEN_511; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 536:59 538:14]
  wire [31:0] ctrl_misc = ctrl_rom_ctrl_content_data[31:0]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 132:31]
  wire  ctrl_itr = ctrl_rom_ctrl_content_data[38]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 134:30]
  wire  ctrl_inst64_nowait = ctrl_rom_ctrl_content_data[34]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 138:40]
  wire  ctrl_last = ctrl_rom_ctrl_content_data[32]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 140:31]
  wire [4:0] ctrl_idx = ctrl_rom_ctrl_content_data[31:27]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 141:30]
  wire [3:0] ctrl_header = ctrl_rom_ctrl_content_data[26:23]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 142:33]
  wire [3:0] ctrl_loc_idx = ctrl_rom_ctrl_content_data[22:19]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 143:34]
  reg [63:0] regback_0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
  reg [63:0] regback_1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
  reg [63:0] regback_2; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
  reg [63:0] regback_3; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
  reg [63:0] regback_4; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
  reg [63:0] regback_5; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
  reg [63:0] regback_6; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
  reg [63:0] regback_7; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
  reg [63:0] regback_8; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
  wire [63:0] pg_base_addr2 = {12'h0,oparg_6,oparg_5,oparg_4,oparg_3,oparg_2,12'h0}; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 153:26]
  wire [11:0] _pg_addr2_plus_T = {opoff, 9'h0}; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 158:48]
  wire [63:0] _GEN_659 = {{52'd0}, _pg_addr2_plus_T}; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 158:39]
  wire [63:0] pg_addr2_plus = pg_base_addr2 | _GEN_659; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 158:39]
  reg [8:0] byte_cnt; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 164:25]
  wire  _writingPage_T_1 = state_register == 5'hd; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 640:20]
  wire  writingPage = _T_96 & _writingPage_T_1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 639:66]
  wire  _T_130 = opcode == 5'he; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 643:65]
  wire  _T_73 = state == 5'h6; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 389:14]
  wire  _T_82 = opcode == 5'hc; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 400:25]
  wire  _GEN_407 = opcode == 5'h8 | opcode == 5'ha | opcode == 5'h10 | opcode == 5'h11 ? 1'h0 : _T_82; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 397:190 170:35]
  wire  _GEN_411 = opcode == 5'h0 ? 1'h0 : _GEN_407; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 170:35 394:53]
  wire  _GEN_415 = io_tx_ready & _GEN_411; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 393:23 170:35]
  wire  _GEN_422 = state == 5'h6 & _GEN_415; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 170:35 389:60]
  wire  _GEN_463 = state == 5'ha | _GEN_422; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 424:60 426:20]
  wire  _GEN_650 = _T_53 & opcode == 5'he | _GEN_463; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 643:99 644:20]
  wire  _consumePageWord_T_1 = ctrl_header == 4'ha; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 642:17]
  wire  _consumePageWord_T_2 = writingPage & ctrl_regacc_wt & _consumePageWord_T_1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 641:55]
  wire  consumePageWord = _consumePageWord_T_2 & _will_next_T; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 642:31]
  wire [6:0] _GEN_660 = {{6'd0}, consumePageWord}; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 648:40]
  wire [6:0] _pageReadAddress_T_5 = page_ptr_in_rw + _GEN_660; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 648:40]
  wire  _pageReadAddress_T = io_tx_ready & io_tx_valid; // @[src/main/scala/chisel3/util/Decoupled.scala 57:35]
  wire [8:0] _GEN_661 = {{8'd0}, _pageReadAddress_T}; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 429:34]
  wire [8:0] _pageReadAddress_T_2 = byte_cnt + _GEN_661; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 429:34]
  wire [5:0] _GEN_464 = state == 5'ha ? _pageReadAddress_T_2[8:3] : 6'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 424:60 429:21 171:36]
  wire [7:0] _GEN_11 = _T_105 & _io_cpu_0_stop_fetch_T_1 ? 8'hff : retarg_0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 183:110 184:15 122:23]
  wire [4:0] _GEN_12 = _T_105 & _io_cpu_0_stop_fetch_T_1 ? 5'h6 : state; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 183:110 185:11 108:22]
  wire [7:0] _GEN_13 = _T_105 & event_pending ? 8'h0 : _GEN_11; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 175:77 176:15]
  wire [4:0] _GEN_15 = _T_105 & event_pending ? 5'h2 : state_register; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 175:77 178:20 114:31]
  wire [4:0] _GEN_16 = _T_105 & event_pending ? 5'h5 : _GEN_12; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 175:77 179:11]
  wire [5:0] _GEN_17 = _T_105 & event_pending ? 6'h0 : cnt_run; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 175:77 180:13 151:24]
  wire [7:0] _GEN_18 = _T_105 & event_pending ? 8'h8 : ctrl_base_addr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 175:77 181:20 131:31]
  wire [4:0] _GEN_20 = _T_104 & io_cpu_0_inited ? 5'h0 : _GEN_15; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 188:74 189:20]
  wire [4:0] _GEN_21 = _T_104 & io_cpu_0_inited ? 5'h5 : _GEN_16; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 188:74 190:11]
  wire [5:0] _GEN_22 = _T_104 & io_cpu_0_inited ? 6'h0 : _GEN_17; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 188:74 191:13]
  wire [1:0] _GEN_23 = _T_104 & io_cpu_0_inited ? 2'h1 : _GEN_2; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 188:74 192:15]
  wire  _T_10 = state == 5'h1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 197:14]
  wire [4:0] rxop = io_rx_bits[4:0]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 200:28]
  wire [2:0] rxoff = io_rx_bits[7:5]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 201:29]
  wire [3:0] _GEN_24 = rxop == 5'h0 | rxop == 5'h10 ? 4'h3 : 4'hb; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 223:97 224:15 227:15]
  wire [4:0] _GEN_25 = rxop == 5'h0 | rxop == 5'h10 ? 5'h1 : trans_bytes; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 223:97 225:21 109:28]
  wire [5:0] _GEN_26 = rxop == 5'h0 | rxop == 5'h10 ? errno : {{1'd0}, rxop}; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 115:22 223:97 228:15]
  wire [4:0] _GEN_27 = rxop == 5'hb ? 5'h10 : _GEN_25; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 221:58 222:21]
  wire [3:0] _GEN_28 = rxop == 5'hb ? 4'h2 : _GEN_24; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 205:13 221:58]
  wire [5:0] _GEN_29 = rxop == 5'hb ? errno : _GEN_26; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 115:22 221:58]
  wire [4:0] _GEN_30 = rxop == 5'h9 ? 5'hc : _GEN_27; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 219:58 220:21]
  wire [3:0] _GEN_31 = rxop == 5'h9 ? 4'h2 : _GEN_28; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 205:13 219:58]
  wire [5:0] _GEN_32 = rxop == 5'h9 ? errno : _GEN_29; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 115:22 219:58]
  wire [4:0] _GEN_33 = rxop == 5'h3 ? 5'h9 : _GEN_30; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 217:56 218:21]
  wire [3:0] _GEN_34 = rxop == 5'h3 ? 4'h2 : _GEN_31; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 205:13 217:56]
  wire [5:0] _GEN_35 = rxop == 5'h3 ? errno : _GEN_32; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 115:22 217:56]
  wire [4:0] _GEN_36 = rxop == 5'h4 | rxop == 5'ha ? 5'h8 : _GEN_33; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 215:100 216:21]
  wire [3:0] _GEN_37 = rxop == 5'h4 | rxop == 5'ha ? 4'h2 : _GEN_34; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 215:100 205:13]
  wire [5:0] _GEN_38 = rxop == 5'h4 | rxop == 5'ha ? errno : _GEN_35; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 215:100 115:22]
  wire [4:0] _GEN_39 = rxop == 5'hc | rxop == 5'he | rxop == 5'h14 ? 5'h7 : _GEN_36; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 213:141 214:21]
  wire [3:0] _GEN_40 = rxop == 5'hc | rxop == 5'he | rxop == 5'h14 ? 4'h2 : _GEN_37; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 205:13 213:141]
  wire [5:0] _GEN_41 = rxop == 5'hc | rxop == 5'he | rxop == 5'h14 ? errno : _GEN_38; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 213:141 115:22]
  wire [4:0] _GEN_42 = rxop == 5'h1e ? 5'h6 : _GEN_39; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 211:57 212:21]
  wire [3:0] _GEN_43 = rxop == 5'h1e ? 4'h2 : _GEN_40; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 205:13 211:57]
  wire [5:0] _GEN_44 = rxop == 5'h1e ? errno : _GEN_41; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 115:22 211:57]
  wire [4:0] _GEN_45 = rxop == 5'h8 ? 5'h4 : _GEN_42; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 209:58 210:21]
  wire [3:0] _GEN_46 = rxop == 5'h8 ? 4'h2 : _GEN_43; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 205:13 209:58]
  wire [5:0] _GEN_47 = rxop == 5'h8 ? errno : _GEN_44; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 115:22 209:58]
  wire [4:0] _GEN_48 = rxop == 5'h1 | rxop == 5'h5 | rxop == 5'h7 | rxop == 5'h11 ? 5'h2 : _GEN_45; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 207:175 208:21]
  wire [3:0] _GEN_49 = rxop == 5'h1 | rxop == 5'h5 | rxop == 5'h7 | rxop == 5'h11 ? 4'h2 : _GEN_46; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 205:13 207:175]
  wire [3:0] _GEN_53 = io_rx_valid ? 4'h1 : trans_pos; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 199:23 204:17 110:26]
  wire [4:0] _GEN_54 = io_rx_valid ? {{1'd0}, _GEN_49} : _GEN_21; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 199:23]
  wire [4:0] _GEN_55 = io_rx_valid ? _GEN_48 : trans_bytes; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 199:23 109:28]
  wire [3:0] _GEN_60 = state == 5'h1 ? _GEN_53 : trans_pos; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 110:26 197:60]
  wire [4:0] _GEN_61 = state == 5'h1 ? _GEN_54 : _GEN_21; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 197:60]
  wire [4:0] _GEN_62 = state == 5'h1 ? _GEN_55 : trans_bytes; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 109:28 197:60]
  wire [2:0] shiftAmount = byte_cnt[2:0]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 239:41]
  wire [7:0] _T_36 = 8'h1 << shiftAmount; // @[src/main/scala/chisel3/util/OneHot.scala 65:12]
  wire  _T_46 = io_rx_ready & io_rx_valid; // @[src/main/scala/chisel3/util/Decoupled.scala 57:35]
  wire  _T_47 = byte_cnt == 9'h1ff; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 242:21]
  wire [8:0] _byte_cnt_T_1 = byte_cnt + 9'h1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 246:30]
  wire [8:0] _GEN_64 = byte_cnt == 9'h1ff ? 9'h0 : _byte_cnt_T_1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 242:31 243:18 246:18]
  wire [4:0] _GEN_65 = byte_cnt == 9'h1ff ? 5'h3 : _GEN_61; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 242:31 244:15]
  wire [8:0] _GEN_67 = _T_46 ? _GEN_64 : byte_cnt; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 240:21 164:25]
  wire [4:0] _GEN_68 = _T_46 ? _GEN_65 : _GEN_61; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 240:21]
  wire  _GEN_69 = state == 5'h9 | _T_10; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 233:59 234:17]
  wire [7:0] page_word_content_0 = state == 5'h9 ? io_rx_bits : 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 168:30 233:59 236:32]
  wire [5:0] page_ptr = state == 5'h9 ? byte_cnt[8:3] : 6'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 233:59 238:14 161:29]
  wire  page_write_mask_0 = state == 5'h9 & _T_36[0]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 233:59 239:21 167:29]
  wire  page_write_mask_1 = state == 5'h9 & _T_36[1]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 233:59 239:21 167:29]
  wire  page_write_mask_2 = state == 5'h9 & _T_36[2]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 233:59 239:21 167:29]
  wire  page_write_mask_3 = state == 5'h9 & _T_36[3]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 233:59 239:21 167:29]
  wire  page_write_mask_4 = state == 5'h9 & _T_36[4]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 233:59 239:21 167:29]
  wire  page_write_mask_5 = state == 5'h9 & _T_36[5]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 233:59 239:21 167:29]
  wire  page_write_mask_6 = state == 5'h9 & _T_36[6]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 233:59 239:21 167:29]
  wire  page_write_mask_7 = state == 5'h9 & _T_36[7]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 233:59 239:21 167:29]
  wire  page_mem_can_write = state == 5'h9 & _T_46; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 232:39 233:59]
  wire [8:0] _GEN_81 = state == 5'h9 ? _GEN_67 : byte_cnt; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 164:25 233:59]
  wire [4:0] _GEN_82 = state == 5'h9 ? _GEN_68 : _GEN_61; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 233:59]
  wire  _capturePageWord_T_1 = _T_96 & ctrl_regacc_rd; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 630:67]
  wire  _capturePageWord_T_2 = ctrl_header == 4'h7; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 631:17]
  wire  _capturePageWord_T_3 = _T_96 & ctrl_regacc_rd & _capturePageWord_T_2; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 630:85]
  wire  capturePageWord = _capturePageWord_T_3 & will_next; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 631:31]
  wire [4:0] _T_50 = trans_pos + 4'h1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 263:22]
  wire  _T_51 = _T_50 == trans_bytes; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 263:29]
  wire [3:0] _GEN_134 = _T_130 ? 4'h9 : 4'h3; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 266:15 267:54 268:17]
  wire [8:0] _GEN_135 = _T_130 ? 9'h0 : _GEN_81; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 267:54 269:20]
  wire [3:0] _trans_pos_T_1 = trans_pos + 4'h1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 272:32]
  wire [3:0] _GEN_136 = _T_50 == trans_bytes ? 4'h0 : _trans_pos_T_1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 263:46 264:19 272:19]
  wire [4:0] _GEN_137 = _T_50 == trans_bytes ? 5'h0 : _GEN_62; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 263:46 265:21]
  wire [4:0] _GEN_138 = _T_50 == trans_bytes ? {{1'd0}, _GEN_134} : _GEN_82; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 263:46]
  wire [8:0] _GEN_139 = _T_50 == trans_bytes ? _GEN_135 : _GEN_81; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 263:46]
  wire [3:0] _GEN_156 = io_rx_valid ? _GEN_136 : _GEN_60; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 261:23]
  wire [4:0] _GEN_157 = io_rx_valid ? _GEN_137 : _GEN_62; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 261:23]
  wire [4:0] _GEN_158 = io_rx_valid ? _GEN_138 : _GEN_82; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 261:23]
  wire [8:0] _GEN_159 = io_rx_valid ? _GEN_139 : _GEN_81; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 261:23]
  wire [3:0] _GEN_177 = state == 5'h2 ? _GEN_156 : _GEN_60; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 259:59]
  wire [4:0] _GEN_178 = state == 5'h2 ? _GEN_157 : _GEN_62; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 259:59]
  wire [4:0] _GEN_179 = state == 5'h2 ? _GEN_158 : _GEN_82; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 259:59]
  wire [8:0] _GEN_180 = state == 5'h2 ? _GEN_159 : _GEN_81; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 259:59]
  wire [2:0] _GEN_181 = _io_cpu_0_stop_fetch_T_1 | _io_cpu_0_stop_fetch_T ? 3'h5 : 3'h6; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 280:11 297:99 298:17]
  wire [5:0] _GEN_182 = _io_cpu_0_stop_fetch_T_1 | _io_cpu_0_stop_fetch_T ? 6'h0 : _GEN_22; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 297:99 299:19]
  wire [4:0] _GEN_183 = _io_cpu_0_stop_fetch_T_1 | _io_cpu_0_stop_fetch_T ? 5'h4 : _GEN_20; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 297:99 300:26]
  wire [7:0] _GEN_184 = _io_cpu_0_stop_fetch_T_1 | _io_cpu_0_stop_fetch_T ? 8'h4b : _GEN_18; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 297:99 301:26]
  wire [2:0] _GEN_186 = 5'he == opcode ? 3'h5 : 3'h6; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 280:11 281:20 380:15]
  wire [4:0] _GEN_187 = 5'he == opcode ? 5'hd : _GEN_20; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 381:24]
  wire [5:0] _GEN_188 = 5'he == opcode ? 6'h0 : _GEN_22; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 382:17]
  wire [7:0] _GEN_189 = 5'he == opcode ? 8'hd6 : _GEN_18; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 383:24]
  wire [6:0] _GEN_191 = 5'he == opcode ? 7'h0 : page_ptr_in_rw; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 385:24 162:31]
  wire [2:0] _GEN_192 = 5'h14 == opcode ? 3'h5 : _GEN_186; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 373:15]
  wire [4:0] _GEN_193 = 5'h14 == opcode ? 5'hc : _GEN_187; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 374:24]
  wire [5:0] _GEN_194 = 5'h14 == opcode ? 6'h0 : _GEN_188; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 375:17]
  wire [7:0] _GEN_195 = 5'h14 == opcode ? 8'h6e : _GEN_189; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 376:24]
  wire [6:0] _GEN_197 = 5'h14 == opcode ? page_ptr_in_rw : _GEN_191; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 162:31]
  wire [2:0] _GEN_198 = 5'hc == opcode ? 3'h5 : _GEN_192; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 365:15]
  wire [4:0] _GEN_199 = 5'hc == opcode ? 5'hb : _GEN_193; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 366:24]
  wire [5:0] _GEN_200 = 5'hc == opcode ? 6'h0 : _GEN_194; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 367:17]
  wire [7:0] _GEN_201 = 5'hc == opcode ? 8'had : _GEN_195; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 368:24]
  wire [6:0] _GEN_203 = 5'hc == opcode ? 7'h0 : _GEN_197; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 370:24]
  wire [2:0] _GEN_204 = 5'h1e == opcode ? 3'h5 : _GEN_198; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 358:15]
  wire [4:0] _GEN_205 = 5'h1e == opcode ? 5'h10 : _GEN_199; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 359:24]
  wire [5:0] _GEN_206 = 5'h1e == opcode ? 6'h0 : _GEN_200; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 360:17]
  wire [7:0] _GEN_207 = 5'h1e == opcode ? 8'h30 : _GEN_201; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 361:24]
  wire [6:0] _GEN_209 = 5'h1e == opcode ? page_ptr_in_rw : _GEN_203; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 162:31]
  wire [7:0] _GEN_210 = 5'h11 == opcode ? user_clk[7:0] : _GEN_13; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 354:21]
  wire [7:0] _GEN_211 = 5'h11 == opcode ? user_clk[15:8] : retarg_1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 354:21 122:23]
  wire [7:0] _GEN_212 = 5'h11 == opcode ? user_clk[23:16] : retarg_2; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 354:21 122:23]
  wire [7:0] _GEN_213 = 5'h11 == opcode ? user_clk[31:24] : retarg_3; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 354:21 122:23]
  wire [7:0] _GEN_214 = 5'h11 == opcode ? user_clk[39:32] : retarg_4; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 354:21 122:23]
  wire [7:0] _GEN_215 = 5'h11 == opcode ? user_clk[47:40] : retarg_5; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 354:21 122:23]
  wire [7:0] _GEN_216 = 5'h11 == opcode ? user_clk[55:48] : retarg_6; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 354:21 122:23]
  wire [7:0] _GEN_217 = 5'h11 == opcode ? user_clk[63:56] : retarg_7; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 354:21 122:23]
  wire [2:0] _GEN_218 = 5'h11 == opcode ? 3'h6 : _GEN_204; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 280:11 281:20]
  wire [4:0] _GEN_219 = 5'h11 == opcode ? _GEN_20 : _GEN_205; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [5:0] _GEN_220 = 5'h11 == opcode ? _GEN_22 : _GEN_206; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [7:0] _GEN_221 = 5'h11 == opcode ? _GEN_18 : _GEN_207; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [6:0] _GEN_223 = 5'h11 == opcode ? page_ptr_in_rw : _GEN_209; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 162:31]
  wire [7:0] _GEN_224 = 5'h10 == opcode ? global_clk[7:0] : _GEN_210; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 349:21]
  wire [7:0] _GEN_225 = 5'h10 == opcode ? global_clk[15:8] : _GEN_211; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 349:21]
  wire [7:0] _GEN_226 = 5'h10 == opcode ? global_clk[23:16] : _GEN_212; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 349:21]
  wire [7:0] _GEN_227 = 5'h10 == opcode ? global_clk[31:24] : _GEN_213; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 349:21]
  wire [7:0] _GEN_228 = 5'h10 == opcode ? global_clk[39:32] : _GEN_214; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 349:21]
  wire [7:0] _GEN_229 = 5'h10 == opcode ? global_clk[47:40] : _GEN_215; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 349:21]
  wire [7:0] _GEN_230 = 5'h10 == opcode ? global_clk[55:48] : _GEN_216; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 349:21]
  wire [7:0] _GEN_231 = 5'h10 == opcode ? global_clk[63:56] : _GEN_217; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 349:21]
  wire [2:0] _GEN_232 = 5'h10 == opcode ? 3'h6 : _GEN_218; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 280:11 281:20]
  wire [4:0] _GEN_233 = 5'h10 == opcode ? _GEN_20 : _GEN_219; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [5:0] _GEN_234 = 5'h10 == opcode ? _GEN_22 : _GEN_220; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [7:0] _GEN_235 = 5'h10 == opcode ? _GEN_18 : _GEN_221; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [6:0] _GEN_237 = 5'h10 == opcode ? page_ptr_in_rw : _GEN_223; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 162:31]
  wire [2:0] _GEN_238 = 5'hb == opcode ? 3'h5 : _GEN_232; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 341:15]
  wire [4:0] _GEN_239 = 5'hb == opcode ? 5'ha : _GEN_233; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 342:24]
  wire [5:0] _GEN_240 = 5'hb == opcode ? 6'h0 : _GEN_234; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 343:17]
  wire [7:0] _GEN_241 = 5'hb == opcode ? 8'h65 : _GEN_235; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 344:24]
  wire [7:0] _GEN_243 = 5'hb == opcode ? _GEN_13 : _GEN_224; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [7:0] _GEN_244 = 5'hb == opcode ? retarg_1 : _GEN_225; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_245 = 5'hb == opcode ? retarg_2 : _GEN_226; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_246 = 5'hb == opcode ? retarg_3 : _GEN_227; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_247 = 5'hb == opcode ? retarg_4 : _GEN_228; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_248 = 5'hb == opcode ? retarg_5 : _GEN_229; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_249 = 5'hb == opcode ? retarg_6 : _GEN_230; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_250 = 5'hb == opcode ? retarg_7 : _GEN_231; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [6:0] _GEN_251 = 5'hb == opcode ? page_ptr_in_rw : _GEN_237; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 162:31]
  wire [2:0] _GEN_252 = 5'ha == opcode ? 3'h5 : _GEN_238; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 334:15]
  wire [4:0] _GEN_253 = 5'ha == opcode ? 5'h9 : _GEN_239; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 335:24]
  wire [5:0] _GEN_254 = 5'ha == opcode ? 6'h0 : _GEN_240; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 336:17]
  wire [7:0] _GEN_255 = 5'ha == opcode ? 8'h5c : _GEN_241; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 337:24]
  wire [7:0] _GEN_257 = 5'ha == opcode ? _GEN_13 : _GEN_243; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [7:0] _GEN_258 = 5'ha == opcode ? retarg_1 : _GEN_244; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_259 = 5'ha == opcode ? retarg_2 : _GEN_245; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_260 = 5'ha == opcode ? retarg_3 : _GEN_246; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_261 = 5'ha == opcode ? retarg_4 : _GEN_247; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_262 = 5'ha == opcode ? retarg_5 : _GEN_248; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_263 = 5'ha == opcode ? retarg_6 : _GEN_249; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_264 = 5'ha == opcode ? retarg_7 : _GEN_250; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [6:0] _GEN_265 = 5'ha == opcode ? page_ptr_in_rw : _GEN_251; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 162:31]
  wire [2:0] _GEN_266 = 5'h9 == opcode ? 3'h5 : _GEN_252; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 327:15]
  wire [4:0] _GEN_267 = 5'h9 == opcode ? 5'h8 : _GEN_253; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 328:24]
  wire [5:0] _GEN_268 = 5'h9 == opcode ? 6'h0 : _GEN_254; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 329:17]
  wire [7:0] _GEN_269 = 5'h9 == opcode ? 8'h45 : _GEN_255; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 330:24]
  wire [7:0] _GEN_271 = 5'h9 == opcode ? _GEN_13 : _GEN_257; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [7:0] _GEN_272 = 5'h9 == opcode ? retarg_1 : _GEN_258; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_273 = 5'h9 == opcode ? retarg_2 : _GEN_259; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_274 = 5'h9 == opcode ? retarg_3 : _GEN_260; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_275 = 5'h9 == opcode ? retarg_4 : _GEN_261; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_276 = 5'h9 == opcode ? retarg_5 : _GEN_262; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_277 = 5'h9 == opcode ? retarg_6 : _GEN_263; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_278 = 5'h9 == opcode ? retarg_7 : _GEN_264; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [6:0] _GEN_279 = 5'h9 == opcode ? page_ptr_in_rw : _GEN_265; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 162:31]
  wire [2:0] _GEN_280 = 5'h8 == opcode ? 3'h5 : _GEN_266; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 320:15]
  wire [4:0] _GEN_281 = 5'h8 == opcode ? 5'h7 : _GEN_267; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 321:24]
  wire [5:0] _GEN_282 = 5'h8 == opcode ? 6'h0 : _GEN_268; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 322:17]
  wire [7:0] _GEN_283 = 5'h8 == opcode ? 8'h3f : _GEN_269; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 323:24]
  wire [7:0] _GEN_285 = 5'h8 == opcode ? _GEN_13 : _GEN_271; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [7:0] _GEN_286 = 5'h8 == opcode ? retarg_1 : _GEN_272; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_287 = 5'h8 == opcode ? retarg_2 : _GEN_273; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_288 = 5'h8 == opcode ? retarg_3 : _GEN_274; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_289 = 5'h8 == opcode ? retarg_4 : _GEN_275; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_290 = 5'h8 == opcode ? retarg_5 : _GEN_276; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_291 = 5'h8 == opcode ? retarg_6 : _GEN_277; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_292 = 5'h8 == opcode ? retarg_7 : _GEN_278; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [6:0] _GEN_293 = 5'h8 == opcode ? page_ptr_in_rw : _GEN_279; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 162:31]
  wire [2:0] _GEN_294 = 5'h7 == opcode ? 3'h5 : _GEN_280; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 313:15]
  wire [4:0] _GEN_295 = 5'h7 == opcode ? 5'hf : _GEN_281; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 314:24]
  wire [5:0] _GEN_296 = 5'h7 == opcode ? 6'h0 : _GEN_282; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 315:17]
  wire [7:0] _GEN_297 = 5'h7 == opcode ? 8'h3d : _GEN_283; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 316:24]
  wire [7:0] _GEN_299 = 5'h7 == opcode ? _GEN_13 : _GEN_285; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [7:0] _GEN_300 = 5'h7 == opcode ? retarg_1 : _GEN_286; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_301 = 5'h7 == opcode ? retarg_2 : _GEN_287; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_302 = 5'h7 == opcode ? retarg_3 : _GEN_288; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_303 = 5'h7 == opcode ? retarg_4 : _GEN_289; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_304 = 5'h7 == opcode ? retarg_5 : _GEN_290; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_305 = 5'h7 == opcode ? retarg_6 : _GEN_291; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_306 = 5'h7 == opcode ? retarg_7 : _GEN_292; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [6:0] _GEN_307 = 5'h7 == opcode ? page_ptr_in_rw : _GEN_293; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 162:31]
  wire [2:0] _GEN_308 = 5'h5 == opcode ? 3'h5 : _GEN_294; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 306:15]
  wire [4:0] _GEN_309 = 5'h5 == opcode ? 5'h5 : _GEN_295; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 307:24]
  wire [5:0] _GEN_310 = 5'h5 == opcode ? 6'h0 : _GEN_296; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 308:17]
  wire [7:0] _GEN_311 = 5'h5 == opcode ? 8'h32 : _GEN_297; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 309:24]
  wire [7:0] _GEN_313 = 5'h5 == opcode ? _GEN_13 : _GEN_299; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [7:0] _GEN_314 = 5'h5 == opcode ? retarg_1 : _GEN_300; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_315 = 5'h5 == opcode ? retarg_2 : _GEN_301; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_316 = 5'h5 == opcode ? retarg_3 : _GEN_302; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_317 = 5'h5 == opcode ? retarg_4 : _GEN_303; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_318 = 5'h5 == opcode ? retarg_5 : _GEN_304; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_319 = 5'h5 == opcode ? retarg_6 : _GEN_305; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_320 = 5'h5 == opcode ? retarg_7 : _GEN_306; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [6:0] _GEN_321 = 5'h5 == opcode ? page_ptr_in_rw : _GEN_307; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 162:31]
  wire [2:0] _GEN_322 = 5'h4 == opcode ? _GEN_181 : _GEN_308; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [5:0] _GEN_323 = 5'h4 == opcode ? _GEN_182 : _GEN_310; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [4:0] _GEN_324 = 5'h4 == opcode ? _GEN_183 : _GEN_309; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [7:0] _GEN_325 = 5'h4 == opcode ? _GEN_184 : _GEN_311; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [7:0] _GEN_327 = 5'h4 == opcode ? _GEN_13 : _GEN_313; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [7:0] _GEN_328 = 5'h4 == opcode ? retarg_1 : _GEN_314; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_329 = 5'h4 == opcode ? retarg_2 : _GEN_315; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_330 = 5'h4 == opcode ? retarg_3 : _GEN_316; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_331 = 5'h4 == opcode ? retarg_4 : _GEN_317; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_332 = 5'h4 == opcode ? retarg_5 : _GEN_318; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_333 = 5'h4 == opcode ? retarg_6 : _GEN_319; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_334 = 5'h4 == opcode ? retarg_7 : _GEN_320; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [6:0] _GEN_335 = 5'h4 == opcode ? page_ptr_in_rw : _GEN_321; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 162:31]
  wire [2:0] _GEN_336 = 5'h3 == opcode ? 3'h5 : _GEN_322; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 290:15]
  wire [4:0] _GEN_337 = 5'h3 == opcode ? 5'h3 : _GEN_324; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 291:24]
  wire [7:0] _GEN_338 = 5'h3 == opcode ? 8'h2b : _GEN_325; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 292:24]
  wire [5:0] _GEN_340 = 5'h3 == opcode ? 6'h0 : _GEN_323; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 294:17]
  wire [7:0] _GEN_341 = 5'h3 == opcode ? _GEN_13 : _GEN_327; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [7:0] _GEN_342 = 5'h3 == opcode ? retarg_1 : _GEN_328; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_343 = 5'h3 == opcode ? retarg_2 : _GEN_329; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_344 = 5'h3 == opcode ? retarg_3 : _GEN_330; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_345 = 5'h3 == opcode ? retarg_4 : _GEN_331; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_346 = 5'h3 == opcode ? retarg_5 : _GEN_332; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_347 = 5'h3 == opcode ? retarg_6 : _GEN_333; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_348 = 5'h3 == opcode ? retarg_7 : _GEN_334; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [6:0] _GEN_349 = 5'h3 == opcode ? page_ptr_in_rw : _GEN_335; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 162:31]
  wire [1:0] _GEN_351 = 5'h1 == opcode ? 2'h1 : _GEN_23; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 287:19]
  wire [2:0] _GEN_352 = 5'h1 == opcode ? 3'h6 : _GEN_336; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 280:11 281:20]
  wire [7:0] _GEN_354 = 5'h1 == opcode ? _GEN_18 : _GEN_338; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [5:0] _GEN_356 = 5'h1 == opcode ? _GEN_22 : _GEN_340; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [7:0] _GEN_357 = 5'h1 == opcode ? _GEN_13 : _GEN_341; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [7:0] _GEN_358 = 5'h1 == opcode ? retarg_1 : _GEN_342; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_359 = 5'h1 == opcode ? retarg_2 : _GEN_343; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_360 = 5'h1 == opcode ? retarg_3 : _GEN_344; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_361 = 5'h1 == opcode ? retarg_4 : _GEN_345; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_362 = 5'h1 == opcode ? retarg_5 : _GEN_346; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_363 = 5'h1 == opcode ? retarg_6 : _GEN_347; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_364 = 5'h1 == opcode ? retarg_7 : _GEN_348; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [6:0] _GEN_365 = 5'h1 == opcode ? page_ptr_in_rw : _GEN_349; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 162:31]
  wire [3:0] _GEN_366 = 5'h0 == opcode ? 4'h8 : {{1'd0}, _GEN_352}; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 283:15]
  wire  _GEN_367 = 5'h0 == opcode ? 1'h0 : 5'h1 == opcode; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 77:15]
  wire [1:0] _GEN_368 = 5'h0 == opcode ? _GEN_23 : _GEN_351; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [7:0] _GEN_370 = 5'h0 == opcode ? _GEN_18 : _GEN_354; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [5:0] _GEN_372 = 5'h0 == opcode ? _GEN_22 : _GEN_356; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [7:0] _GEN_373 = 5'h0 == opcode ? _GEN_13 : _GEN_357; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
  wire [7:0] _GEN_374 = 5'h0 == opcode ? retarg_1 : _GEN_358; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_375 = 5'h0 == opcode ? retarg_2 : _GEN_359; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_376 = 5'h0 == opcode ? retarg_3 : _GEN_360; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_377 = 5'h0 == opcode ? retarg_4 : _GEN_361; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_378 = 5'h0 == opcode ? retarg_5 : _GEN_362; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_379 = 5'h0 == opcode ? retarg_6 : _GEN_363; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [7:0] _GEN_380 = 5'h0 == opcode ? retarg_7 : _GEN_364; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 122:23]
  wire [6:0] _GEN_381 = 5'h0 == opcode ? page_ptr_in_rw : _GEN_365; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20 162:31]
  wire [4:0] _GEN_382 = state == 5'h3 ? 5'h1 : _GEN_178; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 277:56 278:17]
  wire [3:0] _GEN_383 = state == 5'h3 ? 4'h1 : _GEN_177; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 277:56 279:15]
  wire [4:0] _GEN_384 = state == 5'h3 ? {{1'd0}, _GEN_366} : _GEN_179; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 277:56]
  wire  _GEN_385 = state == 5'h3 & _GEN_367; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 277:56 77:15]
  wire [1:0] _GEN_386 = state == 5'h3 ? _GEN_368 : _GEN_23; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 277:56]
  wire [5:0] _GEN_390 = state == 5'h3 ? _GEN_372 : _GEN_22; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 277:56]
  wire [7:0] _GEN_391 = state == 5'h3 ? _GEN_373 : _GEN_13; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 277:56]
  wire [7:0] _GEN_392 = state == 5'h3 ? _GEN_374 : retarg_1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23 277:56]
  wire [7:0] _GEN_393 = state == 5'h3 ? _GEN_375 : retarg_2; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23 277:56]
  wire [7:0] _GEN_394 = state == 5'h3 ? _GEN_376 : retarg_3; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23 277:56]
  wire [7:0] _GEN_395 = state == 5'h3 ? _GEN_377 : retarg_4; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23 277:56]
  wire [7:0] _GEN_396 = state == 5'h3 ? _GEN_378 : retarg_5; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23 277:56]
  wire [7:0] _GEN_397 = state == 5'h3 ? _GEN_379 : retarg_6; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23 277:56]
  wire [7:0] _GEN_398 = state == 5'h3 ? _GEN_380 : retarg_7; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23 277:56]
  wire [6:0] _GEN_399 = state == 5'h3 ? _GEN_381 : page_ptr_in_rw; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 162:31 277:56]
  wire [7:0] _io_tx_bits_T = {opoff,opcode}; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 391:22]
  wire [3:0] _GEN_400 = opcode == 5'hc ? 4'ha : 4'h1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 400:58 401:15 406:15]
  wire [8:0] _GEN_401 = opcode == 5'hc ? 9'h0 : _GEN_180; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 400:58 402:18]
  wire [4:0] _GEN_403 = opcode == 5'hc ? _GEN_382 : 5'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 400:58 405:21]
  wire [4:0] _GEN_404 = opcode == 5'h8 | opcode == 5'ha | opcode == 5'h10 | opcode == 5'h11 ? 5'h8 : _GEN_403; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 397:190 398:21]
  wire [3:0] _GEN_405 = opcode == 5'h8 | opcode == 5'ha | opcode == 5'h10 | opcode == 5'h11 ? 4'h7 : _GEN_400; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 397:190 399:15]
  wire [8:0] _GEN_406 = opcode == 5'h8 | opcode == 5'ha | opcode == 5'h10 | opcode == 5'h11 ? _GEN_180 : _GEN_401; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 397:190]
  wire [4:0] _GEN_408 = opcode == 5'h0 ? 5'he : _GEN_404; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 394:53 395:21]
  wire [3:0] _GEN_409 = opcode == 5'h0 ? 4'h7 : _GEN_405; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 394:53 396:15]
  wire [8:0] _GEN_410 = opcode == 5'h0 ? _GEN_180 : _GEN_406; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 394:53]
  wire [4:0] _GEN_412 = io_tx_ready ? _GEN_408 : _GEN_382; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 393:23]
  wire [4:0] _GEN_413 = io_tx_ready ? {{1'd0}, _GEN_409} : _GEN_384; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 393:23]
  wire [8:0] _GEN_414 = io_tx_ready ? _GEN_410 : _GEN_180; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 393:23]
  wire [7:0] _GEN_417 = state == 5'h6 ? _io_tx_bits_T : 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 389:60 391:16 75:14]
  wire [3:0] _GEN_418 = state == 5'h6 ? 4'h0 : _GEN_383; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 389:60 392:15]
  wire [4:0] _GEN_419 = state == 5'h6 ? _GEN_412 : _GEN_382; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 389:60]
  wire [4:0] _GEN_420 = state == 5'h6 ? _GEN_413 : _GEN_384; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 389:60]
  wire [8:0] _GEN_421 = state == 5'h6 ? _GEN_414 : _GEN_180; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 389:60]
  wire [7:0] _GEN_424 = 4'h1 == trans_pos ? retarg_1 : retarg_0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 413:{16,16}]
  wire [7:0] _GEN_425 = 4'h2 == trans_pos ? retarg_2 : _GEN_424; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 413:{16,16}]
  wire [7:0] _GEN_426 = 4'h3 == trans_pos ? retarg_3 : _GEN_425; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 413:{16,16}]
  wire [7:0] _GEN_427 = 4'h4 == trans_pos ? retarg_4 : _GEN_426; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 413:{16,16}]
  wire [7:0] _GEN_428 = 4'h5 == trans_pos ? retarg_5 : _GEN_427; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 413:{16,16}]
  wire [7:0] _GEN_429 = 4'h6 == trans_pos ? retarg_6 : _GEN_428; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 413:{16,16}]
  wire [7:0] _GEN_430 = 4'h7 == trans_pos ? retarg_7 : _GEN_429; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 413:{16,16}]
  wire [7:0] _GEN_431 = 4'h8 == trans_pos ? retarg_8 : _GEN_430; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 413:{16,16}]
  wire [7:0] _GEN_432 = 4'h9 == trans_pos ? retarg_9 : _GEN_431; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 413:{16,16}]
  wire [7:0] _GEN_433 = 4'ha == trans_pos ? retarg_10 : _GEN_432; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 413:{16,16}]
  wire [7:0] _GEN_434 = 4'hb == trans_pos ? retarg_11 : _GEN_433; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 413:{16,16}]
  wire [7:0] _GEN_435 = 4'hc == trans_pos ? retarg_12 : _GEN_434; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 413:{16,16}]
  wire [7:0] _GEN_436 = 4'hd == trans_pos ? retarg_13 : _GEN_435; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 413:{16,16}]
  wire [7:0] _GEN_437 = 4'he == trans_pos ? 8'h0 : _GEN_436; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 413:{16,16}]
  wire [7:0] _GEN_438 = 4'hf == trans_pos ? 8'h0 : _GEN_437; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 413:{16,16}]
  wire [4:0] _GEN_441 = _T_51 ? 5'h1 : _GEN_420; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 415:46 418:15]
  wire [4:0] _GEN_444 = io_tx_ready ? _GEN_441 : _GEN_420; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 414:23]
  wire  _GEN_445 = state == 5'h7 | _T_73; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 411:59 412:17]
  wire [7:0] _GEN_446 = state == 5'h7 ? _GEN_438 : _GEN_417; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 411:59 413:16]
  wire [4:0] _GEN_449 = state == 5'h7 ? _GEN_444 : _GEN_420; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 411:59]
  wire [7:0] _GEN_450 = page_mem_0_pageReadData_data; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 430:{16,16}]
  wire [7:0] _GEN_451 = 3'h1 == shiftAmount ? page_mem_1_pageReadData_data : _GEN_450; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 430:{16,16}]
  wire [7:0] _GEN_452 = 3'h2 == shiftAmount ? page_mem_2_pageReadData_data : _GEN_451; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 430:{16,16}]
  wire [7:0] _GEN_453 = 3'h3 == shiftAmount ? page_mem_3_pageReadData_data : _GEN_452; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 430:{16,16}]
  wire [7:0] _GEN_454 = 3'h4 == shiftAmount ? page_mem_4_pageReadData_data : _GEN_453; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 430:{16,16}]
  wire [7:0] _GEN_455 = 3'h5 == shiftAmount ? page_mem_5_pageReadData_data : _GEN_454; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 430:{16,16}]
  wire [7:0] _GEN_456 = 3'h6 == shiftAmount ? page_mem_6_pageReadData_data : _GEN_455; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 430:{16,16}]
  wire [7:0] _GEN_457 = 3'h7 == shiftAmount ? page_mem_7_pageReadData_data : _GEN_456; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 430:{16,16}]
  wire [4:0] _GEN_459 = _T_47 ? 5'h1 : _GEN_449; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 432:31 434:15]
  wire [4:0] _GEN_461 = _pageReadAddress_T ? _GEN_459 : _GEN_449; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 431:21]
  wire [4:0] _GEN_467 = state == 5'ha ? _GEN_461 : _GEN_449; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 424:60]
  wire  no_wait_tap = _T_96 & ctrl_inst64_nowait & ctrl_inst64; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 444:88]
  wire  _GEN_479 = state_register == 5'h0 | initialized; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 477:67 478:25 116:28]
  wire [2:0] _GEN_480 = state_register == 5'h0 ? 3'h1 : 3'h6; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 477:67 479:19 481:19]
  wire [5:0] _cnt_run_T_1 = cnt_run + 6'h1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 502:26]
  wire  _T_97 = state_register == 5'hc; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 507:31]
  wire [7:0] _pg_loop_cnt_T_1 = pg_loop_cnt + 8'h1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 508:40]
  wire [7:0] _GEN_491 = state_register == 5'hc ? _pg_loop_cnt_T_1 : pg_loop_cnt; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 507:65 508:25 156:28]
  wire [6:0] _GEN_492 = state_register == 5'hb | _writingPage_T_1 ? 7'h0 : _GEN_399; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 516:124 517:28]
  wire [7:0] _GEN_493 = _T_97 ? 8'h0 : pg_loop_cnt; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 514:65 515:25 156:28]
  wire [6:0] _GEN_494 = _T_97 ? _GEN_399 : _GEN_492; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 514:65]
  wire [5:0] _GEN_496 = ~jump_condition ? _cnt_run_T_1 : _cnt_run_T_1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 502:15 510:36 513:19]
  wire [7:0] _GEN_497 = ~jump_condition ? _GEN_493 : pg_loop_cnt; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 156:28 510:36]
  wire [6:0] _GEN_498 = ~jump_condition ? _GEN_494 : _GEN_399; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 510:36]
  wire [5:0] _GEN_500 = jump_condition ? cnt_rerun : _GEN_496; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 504:29 506:19]
  wire [7:0] _GEN_501 = jump_condition ? _GEN_491 : _GEN_497; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 504:29]
  wire [6:0] _GEN_502 = jump_condition ? _GEN_399 : _GEN_498; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 504:29]
  wire [6:0] _GEN_506 = jump_tap ? _GEN_502 : _GEN_399; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 503:21]
  wire [6:0] _GEN_510 = will_next ? _GEN_506 : _GEN_399; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 501:20]
  wire [6:0] _GEN_514 = state == 5'h5 ? _GEN_510 : _GEN_399; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 499:53]
  wire  _regacc_idx_wire_T_2 = state_register == 5'h7 | state_register == 5'h8; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 625:53]
  wire [4:0] regacc_idx_wire = _regacc_idx_wire_T_2 ? oparg_2[4:0] : ctrl_idx; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 624:25]
  wire [31:0] _ctrl_inst_raw_T_1 = {oparg_5,oparg_4,oparg_3,oparg_2}; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 628:8]
  wire [31:0] ctrl_inst_raw = state_register == 5'h10 ? _ctrl_inst_raw_T_1 : ctrl_misc; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 627:23]
  wire [63:0] satp_value = {4'h8,oparg_3,oparg_2,4'h0,oparg_8,oparg_7,oparg_6,oparg_5,oparg_4}; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 549:23]
  wire  _T_110 = 4'h0 == ctrl_header; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
  wire [7:0] _GEN_536 = ctrl_loc_idx == 4'h2 ? io_cpu_0_regacc_rdata[7:0] : _GEN_393; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 575:38 576:31]
  wire [7:0] _GEN_537 = ctrl_loc_idx == 4'h2 ? retarg_8 : io_cpu_0_regacc_rdata[7:0]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23 575:38 578:31]
  wire [7:0] _GEN_538 = ctrl_loc_idx == 4'h2 ? io_cpu_0_regacc_rdata[15:8] : _GEN_394; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 575:38 576:31]
  wire [7:0] _GEN_539 = ctrl_loc_idx == 4'h2 ? retarg_9 : io_cpu_0_regacc_rdata[15:8]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23 575:38 578:31]
  wire [7:0] _GEN_540 = ctrl_loc_idx == 4'h2 ? io_cpu_0_regacc_rdata[23:16] : _GEN_395; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 575:38 576:31]
  wire [7:0] _GEN_541 = ctrl_loc_idx == 4'h2 ? retarg_10 : io_cpu_0_regacc_rdata[23:16]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23 575:38 578:31]
  wire [7:0] _GEN_542 = ctrl_loc_idx == 4'h2 ? io_cpu_0_regacc_rdata[31:24] : _GEN_396; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 575:38 576:31]
  wire [7:0] _GEN_543 = ctrl_loc_idx == 4'h2 ? retarg_11 : io_cpu_0_regacc_rdata[31:24]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23 575:38 578:31]
  wire [7:0] _GEN_544 = ctrl_loc_idx == 4'h2 ? io_cpu_0_regacc_rdata[39:32] : _GEN_397; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 575:38 576:31]
  wire [7:0] _GEN_545 = ctrl_loc_idx == 4'h2 ? retarg_12 : io_cpu_0_regacc_rdata[39:32]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23 575:38 578:31]
  wire [7:0] _GEN_546 = ctrl_loc_idx == 4'h2 ? io_cpu_0_regacc_rdata[47:40] : _GEN_398; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 575:38 576:31]
  wire [7:0] _GEN_547 = ctrl_loc_idx == 4'h2 ? retarg_13 : io_cpu_0_regacc_rdata[47:40]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23 575:38 578:31]
  wire  _T_119 = 4'h6 == ctrl_header; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
  wire [7:0] _GEN_548 = 4'h6 == ctrl_header ? io_cpu_0_regacc_rdata[7:0] : _GEN_391; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24 584:25]
  wire [7:0] _GEN_549 = 4'h6 == ctrl_header ? io_cpu_0_regacc_rdata[15:8] : _GEN_392; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24 584:25]
  wire [7:0] _GEN_550 = 4'h6 == ctrl_header ? io_cpu_0_regacc_rdata[23:16] : _GEN_393; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24 584:25]
  wire [7:0] _GEN_551 = 4'h6 == ctrl_header ? io_cpu_0_regacc_rdata[31:24] : _GEN_394; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24 584:25]
  wire [7:0] _GEN_552 = 4'h6 == ctrl_header ? io_cpu_0_regacc_rdata[39:32] : _GEN_395; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24 584:25]
  wire [7:0] _GEN_553 = 4'h6 == ctrl_header ? io_cpu_0_regacc_rdata[47:40] : _GEN_396; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24 584:25]
  wire [7:0] _GEN_554 = 4'h6 == ctrl_header ? io_cpu_0_regacc_rdata[55:48] : _GEN_397; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24 584:25]
  wire [7:0] _GEN_555 = 4'h6 == ctrl_header ? io_cpu_0_regacc_rdata[63:56] : _GEN_398; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24 584:25]
  wire [7:0] _GEN_556 = 4'h5 == ctrl_header ? _GEN_536 : _GEN_550; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
  wire [7:0] _GEN_557 = 4'h5 == ctrl_header ? _GEN_537 : retarg_8; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23 565:24]
  wire [7:0] _GEN_558 = 4'h5 == ctrl_header ? _GEN_538 : _GEN_551; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
  wire [7:0] _GEN_559 = 4'h5 == ctrl_header ? _GEN_539 : retarg_9; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23 565:24]
  wire [7:0] _GEN_560 = 4'h5 == ctrl_header ? _GEN_540 : _GEN_552; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
  wire [7:0] _GEN_561 = 4'h5 == ctrl_header ? _GEN_541 : retarg_10; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23 565:24]
  wire [7:0] _GEN_562 = 4'h5 == ctrl_header ? _GEN_542 : _GEN_553; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
  wire [7:0] _GEN_563 = 4'h5 == ctrl_header ? _GEN_543 : retarg_11; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23 565:24]
  wire [7:0] _GEN_564 = 4'h5 == ctrl_header ? _GEN_544 : _GEN_554; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
  wire [7:0] _GEN_565 = 4'h5 == ctrl_header ? _GEN_545 : retarg_12; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23 565:24]
  wire [7:0] _GEN_566 = 4'h5 == ctrl_header ? _GEN_546 : _GEN_555; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
  wire [7:0] _GEN_567 = 4'h5 == ctrl_header ? _GEN_547 : retarg_13; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23 565:24]
  wire [7:0] _GEN_568 = 4'h5 == ctrl_header ? _GEN_391 : _GEN_548; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
  wire [7:0] _GEN_569 = 4'h5 == ctrl_header ? _GEN_392 : _GEN_549; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
  wire [63:0] _GEN_631 = 4'h1 == ctrl_loc_idx ? regback_1 : regback_0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 598:{26,26}]
  wire [63:0] _GEN_632 = 4'h2 == ctrl_loc_idx ? regback_2 : _GEN_631; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 598:{26,26}]
  wire [63:0] _GEN_633 = 4'h3 == ctrl_loc_idx ? regback_3 : _GEN_632; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 598:{26,26}]
  wire [63:0] _GEN_634 = 4'h4 == ctrl_loc_idx ? regback_4 : _GEN_633; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 598:{26,26}]
  wire [63:0] _GEN_635 = 4'h5 == ctrl_loc_idx ? regback_5 : _GEN_634; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 598:{26,26}]
  wire [63:0] _GEN_636 = 4'h6 == ctrl_loc_idx ? regback_6 : _GEN_635; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 598:{26,26}]
  wire [63:0] _GEN_637 = 4'h7 == ctrl_loc_idx ? regback_7 : _GEN_636; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 598:{26,26}]
  wire [63:0] _GEN_638 = 4'h8 == ctrl_loc_idx ? regback_8 : _GEN_637; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 598:{26,26}]
  wire [63:0] regValue = {oparg_11,oparg_10,oparg_9,oparg_8,oparg_7,oparg_6,oparg_5,oparg_4}; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 605:27]
  wire [63:0] memValue = {oparg_15,oparg_14,oparg_13,oparg_12,oparg_11,oparg_10,oparg_9,oparg_8}; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 606:27]
  wire [63:0] _io_cpu_0_regacc_wdata_T_2 = ctrl_loc_idx == 4'h7 ? 64'h0 : memValue; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 608:14]
  wire [63:0] _io_cpu_0_regacc_wdata_T_3 = ctrl_loc_idx == 4'h4 ? regValue : _io_cpu_0_regacc_wdata_T_2; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 607:32]
  wire [63:0] _io_cpu_0_regacc_wdata_T_5 = {16'h0,oparg_7,oparg_6,oparg_5,oparg_4,oparg_3,oparg_2}; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 611:32]
  wire [63:0] _io_cpu_0_regacc_wdata_T_6 = {page_mem_7_pageReadData_data,page_mem_6_pageReadData_data,
    page_mem_5_pageReadData_data,page_mem_4_pageReadData_data,page_mem_3_pageReadData_data,page_mem_2_pageReadData_data,
    page_mem_1_pageReadData_data,page_mem_0_pageReadData_data}; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 617:42]
  wire [63:0] _GEN_639 = 4'hb == ctrl_header ? pg_addr2_plus : 64'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 590:24 620:26 81:20]
  wire [63:0] _GEN_640 = 4'ha == ctrl_header ? _io_cpu_0_regacc_wdata_T_6 : _GEN_639; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 590:24 617:26]
  wire [63:0] _GEN_641 = 4'h8 == ctrl_header ? pg_base_addr2 : _GEN_640; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 590:24 614:26]
  wire [63:0] _GEN_642 = 4'h7 == ctrl_header ? _io_cpu_0_regacc_wdata_T_5 : _GEN_641; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 590:24 611:26]
  wire [63:0] _GEN_643 = _T_119 ? _io_cpu_0_regacc_wdata_T_3 : _GEN_642; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 590:24 607:26]
  wire [63:0] _GEN_644 = 4'h3 == ctrl_header ? satp_value : _GEN_643; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 590:24 601:26]
  wire [63:0] _GEN_645 = 4'h2 == ctrl_header ? _GEN_638 : _GEN_644; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 590:24 598:26]
  wire [63:0] _GEN_646 = 4'h1 == ctrl_header ? 64'h7fffffffff : _GEN_645; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 590:24 595:26]
  wire [63:0] _GEN_647 = _T_110 ? 64'h1f : _GEN_646; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 590:24 592:26]
  wire [6:0] _page_ptr_in_rw_T_1 = page_ptr_in_rw + 7'h1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 633:38]
  wire [6:0] _GEN_649 = capturePageWord ? _page_ptr_in_rw_T_1 : _GEN_514; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 632:25 633:20]
  assign ctrl_rom_ctrl_content_en = 1'h1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 124:29 130:{35,35}]
  assign ctrl_rom_ctrl_content_data = ctrl_rom[ctrl_rom_ctrl_content_addr]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 124:29]
  assign page_mem_0_pageReadData_en = writingPage | _GEN_650; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 646:21 647:20]
  assign page_mem_0_pageReadData_data = page_mem_0[page_mem_0_pageReadData_addr]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  assign page_mem_0_MPORT_data = capturePageWord ? io_cpu_0_regacc_rdata[7:0] : page_word_content_0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 253:19]
  assign page_mem_0_MPORT_addr = capturePageWord ? page_ptr_in_rw[5:0] : page_ptr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 252:22]
  assign page_mem_0_MPORT_mask = capturePageWord | page_write_mask_0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 254:19]
  assign page_mem_0_MPORT_en = page_mem_can_write | capturePageWord; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 251:27]
  assign page_mem_1_pageReadData_en = writingPage | _GEN_650; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 646:21 647:20]
  assign page_mem_1_pageReadData_data = page_mem_1[page_mem_1_pageReadData_addr]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  assign page_mem_1_MPORT_data = capturePageWord ? io_cpu_0_regacc_rdata[15:8] : page_word_content_0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 253:19]
  assign page_mem_1_MPORT_addr = capturePageWord ? page_ptr_in_rw[5:0] : page_ptr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 252:22]
  assign page_mem_1_MPORT_mask = capturePageWord | page_write_mask_1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 254:19]
  assign page_mem_1_MPORT_en = page_mem_can_write | capturePageWord; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 251:27]
  assign page_mem_2_pageReadData_en = writingPage | _GEN_650; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 646:21 647:20]
  assign page_mem_2_pageReadData_data = page_mem_2[page_mem_2_pageReadData_addr]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  assign page_mem_2_MPORT_data = capturePageWord ? io_cpu_0_regacc_rdata[23:16] : page_word_content_0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 253:19]
  assign page_mem_2_MPORT_addr = capturePageWord ? page_ptr_in_rw[5:0] : page_ptr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 252:22]
  assign page_mem_2_MPORT_mask = capturePageWord | page_write_mask_2; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 254:19]
  assign page_mem_2_MPORT_en = page_mem_can_write | capturePageWord; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 251:27]
  assign page_mem_3_pageReadData_en = writingPage | _GEN_650; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 646:21 647:20]
  assign page_mem_3_pageReadData_data = page_mem_3[page_mem_3_pageReadData_addr]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  assign page_mem_3_MPORT_data = capturePageWord ? io_cpu_0_regacc_rdata[31:24] : page_word_content_0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 253:19]
  assign page_mem_3_MPORT_addr = capturePageWord ? page_ptr_in_rw[5:0] : page_ptr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 252:22]
  assign page_mem_3_MPORT_mask = capturePageWord | page_write_mask_3; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 254:19]
  assign page_mem_3_MPORT_en = page_mem_can_write | capturePageWord; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 251:27]
  assign page_mem_4_pageReadData_en = writingPage | _GEN_650; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 646:21 647:20]
  assign page_mem_4_pageReadData_data = page_mem_4[page_mem_4_pageReadData_addr]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  assign page_mem_4_MPORT_data = capturePageWord ? io_cpu_0_regacc_rdata[39:32] : page_word_content_0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 253:19]
  assign page_mem_4_MPORT_addr = capturePageWord ? page_ptr_in_rw[5:0] : page_ptr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 252:22]
  assign page_mem_4_MPORT_mask = capturePageWord | page_write_mask_4; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 254:19]
  assign page_mem_4_MPORT_en = page_mem_can_write | capturePageWord; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 251:27]
  assign page_mem_5_pageReadData_en = writingPage | _GEN_650; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 646:21 647:20]
  assign page_mem_5_pageReadData_data = page_mem_5[page_mem_5_pageReadData_addr]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  assign page_mem_5_MPORT_data = capturePageWord ? io_cpu_0_regacc_rdata[47:40] : page_word_content_0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 253:19]
  assign page_mem_5_MPORT_addr = capturePageWord ? page_ptr_in_rw[5:0] : page_ptr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 252:22]
  assign page_mem_5_MPORT_mask = capturePageWord | page_write_mask_5; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 254:19]
  assign page_mem_5_MPORT_en = page_mem_can_write | capturePageWord; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 251:27]
  assign page_mem_6_pageReadData_en = writingPage | _GEN_650; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 646:21 647:20]
  assign page_mem_6_pageReadData_data = page_mem_6[page_mem_6_pageReadData_addr]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  assign page_mem_6_MPORT_data = capturePageWord ? io_cpu_0_regacc_rdata[55:48] : page_word_content_0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 253:19]
  assign page_mem_6_MPORT_addr = capturePageWord ? page_ptr_in_rw[5:0] : page_ptr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 252:22]
  assign page_mem_6_MPORT_mask = capturePageWord | page_write_mask_6; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 254:19]
  assign page_mem_6_MPORT_en = page_mem_can_write | capturePageWord; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 251:27]
  assign page_mem_7_pageReadData_en = writingPage | _GEN_650; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 646:21 647:20]
  assign page_mem_7_pageReadData_data = page_mem_7[page_mem_7_pageReadData_addr]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
  assign page_mem_7_MPORT_data = capturePageWord ? io_cpu_0_regacc_rdata[63:56] : page_word_content_0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 253:19]
  assign page_mem_7_MPORT_addr = capturePageWord ? page_ptr_in_rw[5:0] : page_ptr; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 252:22]
  assign page_mem_7_MPORT_mask = capturePageWord | page_write_mask_7; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 254:19]
  assign page_mem_7_MPORT_en = page_mem_can_write | capturePageWord; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 251:27]
  assign io_cpu_0_ext_itr = _T_96 ? ctrl_itr : _GEN_385; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 525:54 526:17]
  assign io_cpu_0_stop_fetch = _io_cpu_0_stop_fetch_T_2 | left_user; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 103:46]
  assign io_cpu_0_regacc_rd = _T_96 & ctrl_regacc_rd; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 525:54 527:19 78:17]
  assign io_cpu_0_regacc_wt = _T_96 & ctrl_regacc_wt; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 525:54 528:19 79:17]
  assign io_cpu_0_regacc_idx = _T_96 ? regacc_idx_wire : 5'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 525:54 529:20 80:18]
  assign io_cpu_0_regacc_wdata = ctrl_regacc_wt ? _GEN_647 : 64'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 589:23 81:20]
  assign io_cpu_0_inst64 = _T_96 & ctrl_inst64; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 525:54 530:16 82:14]
  assign io_cpu_0_inst64_raw = _T_96 ? ctrl_inst_raw : 32'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 525:54 533:20 83:18]
  assign io_cpu_0_inst64_nowait = _T_96 & ctrl_inst64_nowait; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 525:54 531:23 84:21]
  assign io_cpu_0_inst64_flush = _T_96 & ctrl_inst64_flush; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 525:54 532:22 85:20]
  assign io_tx_valid = state == 5'ha | _GEN_445; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 424:60 425:17]
  assign io_tx_bits = state == 5'ha ? _GEN_457 : _GEN_446; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 424:60 430:16]
  assign io_rx_ready = state == 5'h2 | _GEN_69; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 259:59 260:17]
  assign io_dbg_sta = {io_dbg_sta_hi,errno}; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 118:20]
  always @(posedge clock) begin
    if (ctrl_rom_ctrl_content_en) begin
      ctrl_rom_ctrl_content_addr <= state == 5'h8 ? 8'h8 : _GEN_524; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 540:59 542:14]
    end
    if (page_mem_0_pageReadData_en) begin
      page_mem_0_pageReadData_addr <= writingPage ? _pageReadAddress_T_5[5:0] : _GEN_464; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 646:21 648:21]
    end
    if (page_mem_0_MPORT_en & page_mem_0_MPORT_mask) begin
      page_mem_0[page_mem_0_MPORT_addr] <= page_mem_0_MPORT_data; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
    end
    if (page_mem_1_pageReadData_en) begin
      page_mem_1_pageReadData_addr <= writingPage ? _pageReadAddress_T_5[5:0] : _GEN_464; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 646:21 648:21]
    end
    if (page_mem_1_MPORT_en & page_mem_1_MPORT_mask) begin
      page_mem_1[page_mem_1_MPORT_addr] <= page_mem_1_MPORT_data; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
    end
    if (page_mem_2_pageReadData_en) begin
      page_mem_2_pageReadData_addr <= writingPage ? _pageReadAddress_T_5[5:0] : _GEN_464; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 646:21 648:21]
    end
    if (page_mem_2_MPORT_en & page_mem_2_MPORT_mask) begin
      page_mem_2[page_mem_2_MPORT_addr] <= page_mem_2_MPORT_data; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
    end
    if (page_mem_3_pageReadData_en) begin
      page_mem_3_pageReadData_addr <= writingPage ? _pageReadAddress_T_5[5:0] : _GEN_464; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 646:21 648:21]
    end
    if (page_mem_3_MPORT_en & page_mem_3_MPORT_mask) begin
      page_mem_3[page_mem_3_MPORT_addr] <= page_mem_3_MPORT_data; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
    end
    if (page_mem_4_pageReadData_en) begin
      page_mem_4_pageReadData_addr <= writingPage ? _pageReadAddress_T_5[5:0] : _GEN_464; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 646:21 648:21]
    end
    if (page_mem_4_MPORT_en & page_mem_4_MPORT_mask) begin
      page_mem_4[page_mem_4_MPORT_addr] <= page_mem_4_MPORT_data; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
    end
    if (page_mem_5_pageReadData_en) begin
      page_mem_5_pageReadData_addr <= writingPage ? _pageReadAddress_T_5[5:0] : _GEN_464; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 646:21 648:21]
    end
    if (page_mem_5_MPORT_en & page_mem_5_MPORT_mask) begin
      page_mem_5[page_mem_5_MPORT_addr] <= page_mem_5_MPORT_data; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
    end
    if (page_mem_6_pageReadData_en) begin
      page_mem_6_pageReadData_addr <= writingPage ? _pageReadAddress_T_5[5:0] : _GEN_464; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 646:21 648:21]
    end
    if (page_mem_6_MPORT_en & page_mem_6_MPORT_mask) begin
      page_mem_6[page_mem_6_MPORT_addr] <= page_mem_6_MPORT_data; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
    end
    if (page_mem_7_pageReadData_en) begin
      page_mem_7_pageReadData_addr <= writingPage ? _pageReadAddress_T_5[5:0] : _GEN_464; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 646:21 648:21]
    end
    if (page_mem_7_MPORT_en & page_mem_7_MPORT_mask) begin
      page_mem_7[page_mem_7_MPORT_addr] <= page_mem_7_MPORT_data; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 160:29]
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 87:26]
      cpu_state <= 2'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 87:26]
    end else if (no_wait_tap) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 464:20]
      if (io_cpu_0_inst64_ready) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 465:27]
        cpu_state <= 2'h3; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 466:17]
      end else begin
        cpu_state <= _GEN_386;
      end
    end else begin
      cpu_state <= _GEN_386;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 88:27]
      global_clk <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 88:27]
    end else begin
      global_clk <= _global_clk_T_1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 90:14]
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 89:25]
      user_clk <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 89:25]
    end else if (io_cpu_0_priv == 2'h0) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 91:26]
      user_clk <= _user_clk_T_1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 92:14]
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 95:30]
      event_pending <= 1'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 95:30]
    end else if (_T_105 & event_pending) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 175:77]
      event_pending <= 1'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 177:19]
    end else begin
      event_pending <= _GEN_1;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 96:26]
      last_priv <= 2'h3; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 96:26]
    end else begin
      last_priv <= io_cpu_0_priv; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 96:26]
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 108:22]
      state <= 5'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 108:22]
    end else if (_T_96) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 472:55]
      if (will_next) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 475:23]
        if (ctrl_last) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 476:25]
          state <= {{2'd0}, _GEN_480};
        end else begin
          state <= _GEN_467;
        end
      end else begin
        state <= _GEN_467;
      end
    end else begin
      state <= _GEN_467;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 109:28]
      trans_bytes <= 5'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 109:28]
    end else if (state == 5'h7) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 411:59]
      if (io_tx_ready) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 414:23]
        if (_T_51) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 415:46]
          trans_bytes <= 5'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 417:21]
        end else begin
          trans_bytes <= _GEN_419;
        end
      end else begin
        trans_bytes <= _GEN_419;
      end
    end else begin
      trans_bytes <= _GEN_419;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 110:26]
      trans_pos <= 4'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 110:26]
    end else if (state == 5'h7) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 411:59]
      if (io_tx_ready) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 414:23]
        if (_T_50 == trans_bytes) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 263:46]
          trans_pos <= 4'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 264:19]
        end else begin
          trans_pos <= _trans_pos_T_1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 272:19]
        end
      end else begin
        trans_pos <= _GEN_418;
      end
    end else begin
      trans_pos <= _GEN_418;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 114:31]
      state_register <= 5'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 114:31]
    end else if (state == 5'h3) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 277:56]
      if (5'h0 == opcode) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
        state_register <= _GEN_20;
      end else if (5'h1 == opcode) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 281:20]
        state_register <= _GEN_20;
      end else begin
        state_register <= _GEN_337;
      end
    end else begin
      state_register <= _GEN_20;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 115:22]
      errno <= 6'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 115:22]
    end else if (state == 5'h1) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 197:60]
      if (io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 199:23]
        if (!(rxop == 5'h1 | rxop == 5'h5 | rxop == 5'h7 | rxop == 5'h11)) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 207:175]
          errno <= _GEN_47;
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 116:28]
      initialized <= 1'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 116:28]
    end else if (_T_96) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 472:55]
      if (will_next) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 475:23]
        if (ctrl_last) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 476:25]
          initialized <= _GEN_479;
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 119:23]
      opcode <= 5'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 119:23]
    end else if (state == 5'h1) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 197:60]
      if (io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 199:23]
        opcode <= rxop; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 202:14]
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 120:22]
      opoff <= 3'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 120:22]
    end else if (state == 5'h1) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 197:60]
      if (io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 199:23]
        opoff <= rxoff; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 203:13]
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
      oparg_2 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
    end else if (state == 5'h2) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 259:59]
      if (io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 261:23]
        if (4'h2 == trans_pos) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
          oparg_2 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
      oparg_3 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
    end else if (state == 5'h2) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 259:59]
      if (io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 261:23]
        if (4'h3 == trans_pos) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
          oparg_3 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
      oparg_4 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
    end else if (state == 5'h2) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 259:59]
      if (io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 261:23]
        if (4'h4 == trans_pos) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
          oparg_4 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
      oparg_5 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
    end else if (state == 5'h2) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 259:59]
      if (io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 261:23]
        if (4'h5 == trans_pos) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
          oparg_5 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
      oparg_6 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
    end else if (state == 5'h2) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 259:59]
      if (io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 261:23]
        if (4'h6 == trans_pos) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
          oparg_6 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
      oparg_7 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
    end else if (state == 5'h2) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 259:59]
      if (io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 261:23]
        if (4'h7 == trans_pos) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
          oparg_7 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
      oparg_8 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
    end else if (state == 5'h2) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 259:59]
      if (io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 261:23]
        if (4'h8 == trans_pos) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
          oparg_8 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
      oparg_9 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
    end else if (state == 5'h2) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 259:59]
      if (io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 261:23]
        if (4'h9 == trans_pos) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
          oparg_9 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
      oparg_10 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
    end else if (state == 5'h2) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 259:59]
      if (io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 261:23]
        if (4'ha == trans_pos) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
          oparg_10 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
      oparg_11 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
    end else if (state == 5'h2) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 259:59]
      if (io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 261:23]
        if (4'hb == trans_pos) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
          oparg_11 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
      oparg_12 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
    end else if (state == 5'h2) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 259:59]
      if (io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 261:23]
        if (4'hc == trans_pos) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
          oparg_12 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
      oparg_13 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
    end else if (state == 5'h2) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 259:59]
      if (io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 261:23]
        if (4'hd == trans_pos) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
          oparg_13 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
      oparg_14 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
    end else if (state == 5'h2) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 259:59]
      if (io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 261:23]
        if (4'he == trans_pos) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
          oparg_14 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
      oparg_15 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 121:22]
    end else if (state == 5'h2) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 259:59]
      if (io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 261:23]
        if (4'hf == trans_pos) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
          oparg_15 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 262:24]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
      retarg_0 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
    end else if (_capturePageWord_T_1 & _will_next_T) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 564:92]
      if (4'h0 == ctrl_header) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        retarg_0 <= _GEN_391;
      end else if (4'h4 == ctrl_header) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        retarg_0 <= _GEN_391;
      end else begin
        retarg_0 <= _GEN_568;
      end
    end else begin
      retarg_0 <= _GEN_391;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
      retarg_1 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
    end else if (_capturePageWord_T_1 & _will_next_T) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 564:92]
      if (4'h0 == ctrl_header) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        retarg_1 <= _GEN_392;
      end else if (4'h4 == ctrl_header) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        retarg_1 <= io_cpu_0_regacc_rdata[7:0]; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 570:19]
      end else begin
        retarg_1 <= _GEN_569;
      end
    end else begin
      retarg_1 <= _GEN_392;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
      retarg_2 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
    end else if (_capturePageWord_T_1 & _will_next_T) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 564:92]
      if (4'h0 == ctrl_header) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        retarg_2 <= _GEN_393;
      end else if (4'h4 == ctrl_header) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        retarg_2 <= _GEN_393;
      end else begin
        retarg_2 <= _GEN_556;
      end
    end else begin
      retarg_2 <= _GEN_393;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
      retarg_3 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
    end else if (_capturePageWord_T_1 & _will_next_T) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 564:92]
      if (4'h0 == ctrl_header) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        retarg_3 <= _GEN_394;
      end else if (4'h4 == ctrl_header) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        retarg_3 <= _GEN_394;
      end else begin
        retarg_3 <= _GEN_558;
      end
    end else begin
      retarg_3 <= _GEN_394;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
      retarg_4 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
    end else if (_capturePageWord_T_1 & _will_next_T) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 564:92]
      if (4'h0 == ctrl_header) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        retarg_4 <= _GEN_395;
      end else if (4'h4 == ctrl_header) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        retarg_4 <= _GEN_395;
      end else begin
        retarg_4 <= _GEN_560;
      end
    end else begin
      retarg_4 <= _GEN_395;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
      retarg_5 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
    end else if (_capturePageWord_T_1 & _will_next_T) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 564:92]
      if (4'h0 == ctrl_header) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        retarg_5 <= _GEN_396;
      end else if (4'h4 == ctrl_header) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        retarg_5 <= _GEN_396;
      end else begin
        retarg_5 <= _GEN_562;
      end
    end else begin
      retarg_5 <= _GEN_396;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
      retarg_6 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
    end else if (_capturePageWord_T_1 & _will_next_T) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 564:92]
      if (4'h0 == ctrl_header) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        retarg_6 <= _GEN_397;
      end else if (4'h4 == ctrl_header) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        retarg_6 <= _GEN_397;
      end else begin
        retarg_6 <= _GEN_564;
      end
    end else begin
      retarg_6 <= _GEN_397;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
      retarg_7 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
    end else if (_capturePageWord_T_1 & _will_next_T) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 564:92]
      if (4'h0 == ctrl_header) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        retarg_7 <= _GEN_398;
      end else if (4'h4 == ctrl_header) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        retarg_7 <= _GEN_398;
      end else begin
        retarg_7 <= _GEN_566;
      end
    end else begin
      retarg_7 <= _GEN_398;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
      retarg_8 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
    end else if (_capturePageWord_T_1 & _will_next_T) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 564:92]
      if (!(4'h0 == ctrl_header)) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        if (!(4'h4 == ctrl_header)) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
          retarg_8 <= _GEN_557;
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
      retarg_9 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
    end else if (_capturePageWord_T_1 & _will_next_T) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 564:92]
      if (!(4'h0 == ctrl_header)) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        if (!(4'h4 == ctrl_header)) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
          retarg_9 <= _GEN_559;
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
      retarg_10 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
    end else if (_capturePageWord_T_1 & _will_next_T) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 564:92]
      if (!(4'h0 == ctrl_header)) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        if (!(4'h4 == ctrl_header)) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
          retarg_10 <= _GEN_561;
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
      retarg_11 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
    end else if (_capturePageWord_T_1 & _will_next_T) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 564:92]
      if (!(4'h0 == ctrl_header)) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        if (!(4'h4 == ctrl_header)) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
          retarg_11 <= _GEN_563;
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
      retarg_12 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
    end else if (_capturePageWord_T_1 & _will_next_T) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 564:92]
      if (!(4'h0 == ctrl_header)) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        if (!(4'h4 == ctrl_header)) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
          retarg_12 <= _GEN_565;
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
      retarg_13 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 122:23]
    end else if (_capturePageWord_T_1 & _will_next_T) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 564:92]
      if (!(4'h0 == ctrl_header)) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        if (!(4'h4 == ctrl_header)) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
          retarg_13 <= _GEN_567;
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 151:24]
      cnt_run <= 6'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 151:24]
    end else if (state == 5'h5) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 499:53]
      if (will_next) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 501:20]
        if (jump_tap) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 503:21]
          cnt_run <= _GEN_500;
        end else begin
          cnt_run <= _cnt_run_T_1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 502:15]
        end
      end else begin
        cnt_run <= _GEN_390;
      end
    end else begin
      cnt_run <= _GEN_390;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 156:28]
      pg_loop_cnt <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 156:28]
    end else if (state == 5'h5) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 499:53]
      if (will_next) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 501:20]
        if (jump_tap) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 503:21]
          pg_loop_cnt <= _GEN_501;
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 162:31]
      page_ptr_in_rw <= 7'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 162:31]
    end else if (writingPage) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 646:21]
      if (consumePageWord) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 649:27]
        page_ptr_in_rw <= _page_ptr_in_rw_T_1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 650:22]
      end else begin
        page_ptr_in_rw <= _GEN_649;
      end
    end else begin
      page_ptr_in_rw <= _GEN_649;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 131:31]
      ctrl_base_addr <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 131:31]
    end else if (state == 5'h8) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 540:59]
      ctrl_base_addr <= 8'h8; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 541:20]
    end else if (state == 5'h0) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 536:59]
      ctrl_base_addr <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 537:20]
    end else if (state == 5'h3) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 277:56]
      ctrl_base_addr <= _GEN_370;
    end else begin
      ctrl_base_addr <= _GEN_18;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
      regback_0 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
    end else if (_capturePageWord_T_1 & _will_next_T) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 564:92]
      if (4'h0 == ctrl_header) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        if (4'h0 == ctrl_loc_idx) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 567:31]
          regback_0 <= io_cpu_0_regacc_rdata; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 567:31]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
      regback_1 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
    end else if (_capturePageWord_T_1 & _will_next_T) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 564:92]
      if (4'h0 == ctrl_header) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        if (4'h1 == ctrl_loc_idx) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 567:31]
          regback_1 <= io_cpu_0_regacc_rdata; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 567:31]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
      regback_2 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
    end else if (_capturePageWord_T_1 & _will_next_T) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 564:92]
      if (4'h0 == ctrl_header) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        if (4'h2 == ctrl_loc_idx) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 567:31]
          regback_2 <= io_cpu_0_regacc_rdata; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 567:31]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
      regback_3 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
    end else if (_capturePageWord_T_1 & _will_next_T) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 564:92]
      if (4'h0 == ctrl_header) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        if (4'h3 == ctrl_loc_idx) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 567:31]
          regback_3 <= io_cpu_0_regacc_rdata; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 567:31]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
      regback_4 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
    end else if (_capturePageWord_T_1 & _will_next_T) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 564:92]
      if (4'h0 == ctrl_header) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        if (4'h4 == ctrl_loc_idx) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 567:31]
          regback_4 <= io_cpu_0_regacc_rdata; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 567:31]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
      regback_5 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
    end else if (_capturePageWord_T_1 & _will_next_T) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 564:92]
      if (4'h0 == ctrl_header) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        if (4'h5 == ctrl_loc_idx) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 567:31]
          regback_5 <= io_cpu_0_regacc_rdata; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 567:31]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
      regback_6 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
    end else if (_capturePageWord_T_1 & _will_next_T) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 564:92]
      if (4'h0 == ctrl_header) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        if (4'h6 == ctrl_loc_idx) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 567:31]
          regback_6 <= io_cpu_0_regacc_rdata; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 567:31]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
      regback_7 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
    end else if (_capturePageWord_T_1 & _will_next_T) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 564:92]
      if (4'h0 == ctrl_header) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        if (4'h7 == ctrl_loc_idx) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 567:31]
          regback_7 <= io_cpu_0_regacc_rdata; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 567:31]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
      regback_8 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 152:24]
    end else if (_capturePageWord_T_1 & _will_next_T) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 564:92]
      if (4'h0 == ctrl_header) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 565:24]
        if (4'h8 == ctrl_loc_idx) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 567:31]
          regback_8 <= io_cpu_0_regacc_rdata; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 567:31]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 164:25]
      byte_cnt <= 9'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 164:25]
    end else if (state == 5'ha) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 424:60]
      if (_pageReadAddress_T) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 431:21]
        if (byte_cnt == 9'h1ff) begin // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 242:31]
          byte_cnt <= 9'h0; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 243:18]
        end else begin
          byte_cnt <= _byte_cnt_T_1; // @[src/main/scala/nulctrl/NulCtrlMPMicrocode.scala 246:18]
        end
      end else begin
        byte_cnt <= _GEN_421;
      end
    end else begin
      byte_cnt <= _GEN_421;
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
  integer initvar;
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
  _RAND_1 = {1{`RANDOM}};
  for (initvar = 0; initvar < 64; initvar = initvar+1)
    page_mem_0[initvar] = _RAND_1[7:0];
  _RAND_3 = {1{`RANDOM}};
  for (initvar = 0; initvar < 64; initvar = initvar+1)
    page_mem_1[initvar] = _RAND_3[7:0];
  _RAND_5 = {1{`RANDOM}};
  for (initvar = 0; initvar < 64; initvar = initvar+1)
    page_mem_2[initvar] = _RAND_5[7:0];
  _RAND_7 = {1{`RANDOM}};
  for (initvar = 0; initvar < 64; initvar = initvar+1)
    page_mem_3[initvar] = _RAND_7[7:0];
  _RAND_9 = {1{`RANDOM}};
  for (initvar = 0; initvar < 64; initvar = initvar+1)
    page_mem_4[initvar] = _RAND_9[7:0];
  _RAND_11 = {1{`RANDOM}};
  for (initvar = 0; initvar < 64; initvar = initvar+1)
    page_mem_5[initvar] = _RAND_11[7:0];
  _RAND_13 = {1{`RANDOM}};
  for (initvar = 0; initvar < 64; initvar = initvar+1)
    page_mem_6[initvar] = _RAND_13[7:0];
  _RAND_15 = {1{`RANDOM}};
  for (initvar = 0; initvar < 64; initvar = initvar+1)
    page_mem_7[initvar] = _RAND_15[7:0];
`endif // RANDOMIZE_MEM_INIT
`ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  ctrl_rom_ctrl_content_addr = _RAND_0[7:0];
  _RAND_2 = {1{`RANDOM}};
  page_mem_0_pageReadData_addr = _RAND_2[5:0];
  _RAND_4 = {1{`RANDOM}};
  page_mem_1_pageReadData_addr = _RAND_4[5:0];
  _RAND_6 = {1{`RANDOM}};
  page_mem_2_pageReadData_addr = _RAND_6[5:0];
  _RAND_8 = {1{`RANDOM}};
  page_mem_3_pageReadData_addr = _RAND_8[5:0];
  _RAND_10 = {1{`RANDOM}};
  page_mem_4_pageReadData_addr = _RAND_10[5:0];
  _RAND_12 = {1{`RANDOM}};
  page_mem_5_pageReadData_addr = _RAND_12[5:0];
  _RAND_14 = {1{`RANDOM}};
  page_mem_6_pageReadData_addr = _RAND_14[5:0];
  _RAND_16 = {1{`RANDOM}};
  page_mem_7_pageReadData_addr = _RAND_16[5:0];
  _RAND_17 = {1{`RANDOM}};
  cpu_state = _RAND_17[1:0];
  _RAND_18 = {2{`RANDOM}};
  global_clk = _RAND_18[63:0];
  _RAND_19 = {2{`RANDOM}};
  user_clk = _RAND_19[63:0];
  _RAND_20 = {1{`RANDOM}};
  event_pending = _RAND_20[0:0];
  _RAND_21 = {1{`RANDOM}};
  last_priv = _RAND_21[1:0];
  _RAND_22 = {1{`RANDOM}};
  state = _RAND_22[4:0];
  _RAND_23 = {1{`RANDOM}};
  trans_bytes = _RAND_23[4:0];
  _RAND_24 = {1{`RANDOM}};
  trans_pos = _RAND_24[3:0];
  _RAND_25 = {1{`RANDOM}};
  state_register = _RAND_25[4:0];
  _RAND_26 = {1{`RANDOM}};
  errno = _RAND_26[5:0];
  _RAND_27 = {1{`RANDOM}};
  initialized = _RAND_27[0:0];
  _RAND_28 = {1{`RANDOM}};
  opcode = _RAND_28[4:0];
  _RAND_29 = {1{`RANDOM}};
  opoff = _RAND_29[2:0];
  _RAND_30 = {1{`RANDOM}};
  oparg_2 = _RAND_30[7:0];
  _RAND_31 = {1{`RANDOM}};
  oparg_3 = _RAND_31[7:0];
  _RAND_32 = {1{`RANDOM}};
  oparg_4 = _RAND_32[7:0];
  _RAND_33 = {1{`RANDOM}};
  oparg_5 = _RAND_33[7:0];
  _RAND_34 = {1{`RANDOM}};
  oparg_6 = _RAND_34[7:0];
  _RAND_35 = {1{`RANDOM}};
  oparg_7 = _RAND_35[7:0];
  _RAND_36 = {1{`RANDOM}};
  oparg_8 = _RAND_36[7:0];
  _RAND_37 = {1{`RANDOM}};
  oparg_9 = _RAND_37[7:0];
  _RAND_38 = {1{`RANDOM}};
  oparg_10 = _RAND_38[7:0];
  _RAND_39 = {1{`RANDOM}};
  oparg_11 = _RAND_39[7:0];
  _RAND_40 = {1{`RANDOM}};
  oparg_12 = _RAND_40[7:0];
  _RAND_41 = {1{`RANDOM}};
  oparg_13 = _RAND_41[7:0];
  _RAND_42 = {1{`RANDOM}};
  oparg_14 = _RAND_42[7:0];
  _RAND_43 = {1{`RANDOM}};
  oparg_15 = _RAND_43[7:0];
  _RAND_44 = {1{`RANDOM}};
  retarg_0 = _RAND_44[7:0];
  _RAND_45 = {1{`RANDOM}};
  retarg_1 = _RAND_45[7:0];
  _RAND_46 = {1{`RANDOM}};
  retarg_2 = _RAND_46[7:0];
  _RAND_47 = {1{`RANDOM}};
  retarg_3 = _RAND_47[7:0];
  _RAND_48 = {1{`RANDOM}};
  retarg_4 = _RAND_48[7:0];
  _RAND_49 = {1{`RANDOM}};
  retarg_5 = _RAND_49[7:0];
  _RAND_50 = {1{`RANDOM}};
  retarg_6 = _RAND_50[7:0];
  _RAND_51 = {1{`RANDOM}};
  retarg_7 = _RAND_51[7:0];
  _RAND_52 = {1{`RANDOM}};
  retarg_8 = _RAND_52[7:0];
  _RAND_53 = {1{`RANDOM}};
  retarg_9 = _RAND_53[7:0];
  _RAND_54 = {1{`RANDOM}};
  retarg_10 = _RAND_54[7:0];
  _RAND_55 = {1{`RANDOM}};
  retarg_11 = _RAND_55[7:0];
  _RAND_56 = {1{`RANDOM}};
  retarg_12 = _RAND_56[7:0];
  _RAND_57 = {1{`RANDOM}};
  retarg_13 = _RAND_57[7:0];
  _RAND_58 = {1{`RANDOM}};
  cnt_run = _RAND_58[5:0];
  _RAND_59 = {1{`RANDOM}};
  pg_loop_cnt = _RAND_59[7:0];
  _RAND_60 = {1{`RANDOM}};
  page_ptr_in_rw = _RAND_60[6:0];
  _RAND_61 = {1{`RANDOM}};
  ctrl_base_addr = _RAND_61[7:0];
  _RAND_62 = {2{`RANDOM}};
  regback_0 = _RAND_62[63:0];
  _RAND_63 = {2{`RANDOM}};
  regback_1 = _RAND_63[63:0];
  _RAND_64 = {2{`RANDOM}};
  regback_2 = _RAND_64[63:0];
  _RAND_65 = {2{`RANDOM}};
  regback_3 = _RAND_65[63:0];
  _RAND_66 = {2{`RANDOM}};
  regback_4 = _RAND_66[63:0];
  _RAND_67 = {2{`RANDOM}};
  regback_5 = _RAND_67[63:0];
  _RAND_68 = {2{`RANDOM}};
  regback_6 = _RAND_68[63:0];
  _RAND_69 = {2{`RANDOM}};
  regback_7 = _RAND_69[63:0];
  _RAND_70 = {2{`RANDOM}};
  regback_8 = _RAND_70[63:0];
  _RAND_71 = {1{`RANDOM}};
  byte_cnt = _RAND_71[8:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
initial begin
  $readmemh("src/main/resources/fase_ctrl_microcode.hex", ctrl_rom);
end
endmodule
