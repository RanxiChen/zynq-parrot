module NulCPUCtrlMP(
  input         clock,
  input         reset,
  input         io_cpu_0_inited, // @[src/main/scala/nulctrl/NulCtrlMP.scala 20:16]
  input  [1:0]  io_cpu_0_priv, // @[src/main/scala/nulctrl/NulCtrlMP.scala 20:16]
  output        io_cpu_0_ext_itr, // @[src/main/scala/nulctrl/NulCtrlMP.scala 20:16]
  output        io_cpu_0_stop_fetch, // @[src/main/scala/nulctrl/NulCtrlMP.scala 20:16]
  output        io_cpu_0_regacc_rd, // @[src/main/scala/nulctrl/NulCtrlMP.scala 20:16]
  output        io_cpu_0_regacc_wt, // @[src/main/scala/nulctrl/NulCtrlMP.scala 20:16]
  output [4:0]  io_cpu_0_regacc_idx, // @[src/main/scala/nulctrl/NulCtrlMP.scala 20:16]
  output [63:0] io_cpu_0_regacc_wdata, // @[src/main/scala/nulctrl/NulCtrlMP.scala 20:16]
  input  [63:0] io_cpu_0_regacc_rdata, // @[src/main/scala/nulctrl/NulCtrlMP.scala 20:16]
  input         io_cpu_0_regacc_busy, // @[src/main/scala/nulctrl/NulCtrlMP.scala 20:16]
  output        io_cpu_0_inst64, // @[src/main/scala/nulctrl/NulCtrlMP.scala 20:16]
  output [31:0] io_cpu_0_inst64_raw, // @[src/main/scala/nulctrl/NulCtrlMP.scala 20:16]
  output        io_cpu_0_inst64_nowait, // @[src/main/scala/nulctrl/NulCtrlMP.scala 20:16]
  input         io_cpu_0_inst64_ready, // @[src/main/scala/nulctrl/NulCtrlMP.scala 20:16]
  output        io_cpu_0_inst64_flush, // @[src/main/scala/nulctrl/NulCtrlMP.scala 20:16]
  input         io_cpu_0_inst64_busy, // @[src/main/scala/nulctrl/NulCtrlMP.scala 20:16]
  input         io_tx_ready, // @[src/main/scala/nulctrl/NulCtrlMP.scala 20:16]
  output        io_tx_valid, // @[src/main/scala/nulctrl/NulCtrlMP.scala 20:16]
  output [7:0]  io_tx_bits, // @[src/main/scala/nulctrl/NulCtrlMP.scala 20:16]
  output        io_rx_ready, // @[src/main/scala/nulctrl/NulCtrlMP.scala 20:16]
  input         io_rx_valid, // @[src/main/scala/nulctrl/NulCtrlMP.scala 20:16]
  input  [7:0]  io_rx_bits, // @[src/main/scala/nulctrl/NulCtrlMP.scala 20:16]
  output [7:0]  io_dbg_sta // @[src/main/scala/nulctrl/NulCtrlMP.scala 20:16]
);
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_0;
  reg [63:0] _RAND_1;
  reg [63:0] _RAND_2;
  reg [31:0] _RAND_3;
  reg [31:0] _RAND_4;
  reg [31:0] _RAND_5;
  reg [31:0] _RAND_6;
  reg [31:0] _RAND_7;
  reg [31:0] _RAND_8;
  reg [31:0] _RAND_9;
  reg [31:0] _RAND_10;
  reg [31:0] _RAND_11;
  reg [31:0] _RAND_12;
  reg [31:0] _RAND_13;
  reg [31:0] _RAND_14;
  reg [31:0] _RAND_15;
  reg [31:0] _RAND_16;
  reg [31:0] _RAND_17;
  reg [31:0] _RAND_18;
  reg [31:0] _RAND_19;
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
  reg [63:0] _RAND_40;
  reg [63:0] _RAND_41;
  reg [63:0] _RAND_42;
  reg [63:0] _RAND_43;
  reg [63:0] _RAND_44;
  reg [63:0] _RAND_45;
  reg [63:0] _RAND_46;
  reg [63:0] _RAND_47;
  reg [63:0] _RAND_48;
  reg [63:0] _RAND_49;
  reg [31:0] _RAND_50;
  reg [63:0] _RAND_51;
  reg [63:0] _RAND_52;
  reg [63:0] _RAND_53;
  reg [63:0] _RAND_54;
  reg [63:0] _RAND_55;
  reg [63:0] _RAND_56;
  reg [63:0] _RAND_57;
  reg [63:0] _RAND_58;
  reg [63:0] _RAND_59;
  reg [63:0] _RAND_60;
  reg [63:0] _RAND_61;
  reg [63:0] _RAND_62;
  reg [63:0] _RAND_63;
  reg [63:0] _RAND_64;
  reg [63:0] _RAND_65;
  reg [63:0] _RAND_66;
  reg [63:0] _RAND_67;
  reg [63:0] _RAND_68;
  reg [63:0] _RAND_69;
  reg [63:0] _RAND_70;
  reg [63:0] _RAND_71;
  reg [63:0] _RAND_72;
  reg [63:0] _RAND_73;
  reg [63:0] _RAND_74;
  reg [63:0] _RAND_75;
  reg [63:0] _RAND_76;
  reg [63:0] _RAND_77;
  reg [63:0] _RAND_78;
  reg [63:0] _RAND_79;
  reg [63:0] _RAND_80;
  reg [63:0] _RAND_81;
  reg [63:0] _RAND_82;
  reg [63:0] _RAND_83;
  reg [63:0] _RAND_84;
  reg [63:0] _RAND_85;
  reg [63:0] _RAND_86;
  reg [63:0] _RAND_87;
  reg [63:0] _RAND_88;
  reg [63:0] _RAND_89;
  reg [63:0] _RAND_90;
  reg [63:0] _RAND_91;
  reg [63:0] _RAND_92;
  reg [63:0] _RAND_93;
  reg [63:0] _RAND_94;
  reg [63:0] _RAND_95;
  reg [63:0] _RAND_96;
  reg [63:0] _RAND_97;
  reg [63:0] _RAND_98;
  reg [63:0] _RAND_99;
  reg [63:0] _RAND_100;
  reg [63:0] _RAND_101;
  reg [63:0] _RAND_102;
  reg [63:0] _RAND_103;
  reg [63:0] _RAND_104;
  reg [63:0] _RAND_105;
  reg [63:0] _RAND_106;
  reg [63:0] _RAND_107;
  reg [63:0] _RAND_108;
  reg [63:0] _RAND_109;
  reg [63:0] _RAND_110;
  reg [63:0] _RAND_111;
  reg [63:0] _RAND_112;
  reg [63:0] _RAND_113;
  reg [63:0] _RAND_114;
  reg [31:0] _RAND_115;
  reg [31:0] _RAND_116;
  reg [31:0] _RAND_117;
  reg [31:0] _RAND_118;
  reg [31:0] _RAND_119;
  reg [31:0] _RAND_120;
  reg [31:0] _RAND_121;
  reg [31:0] _RAND_122;
  reg [31:0] _RAND_123;
  reg [31:0] _RAND_124;
`endif // RANDOMIZE_REG_INIT
  reg [1:0] cpu_state; // @[src/main/scala/nulctrl/NulCtrlMP.scala 32:28]
  reg [63:0] global_clk; // @[src/main/scala/nulctrl/NulCtrlMP.scala 43:29]
  reg [63:0] user_clk; // @[src/main/scala/nulctrl/NulCtrlMP.scala 44:27]
  wire [63:0] _global_clk_T_1 = global_clk + 64'h1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 45:30]
  wire [63:0] _user_clk_T_1 = user_clk + 64'h1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 47:30]
  reg  event_pending; // @[src/main/scala/nulctrl/NulCtrlMP.scala 50:32]
  reg [1:0] last_priv; // @[src/main/scala/nulctrl/NulCtrlMP.scala 51:28]
  wire  left_user = last_priv == 2'h0 & io_cpu_0_priv != 2'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 52:39]
  wire  _GEN_1 = left_user & cpu_state == 2'h3 | event_pending; // @[src/main/scala/nulctrl/NulCtrlMP.scala 53:47 54:23 50:32]
  wire [1:0] _GEN_2 = left_user & cpu_state == 2'h3 ? 2'h2 : cpu_state; // @[src/main/scala/nulctrl/NulCtrlMP.scala 53:47 55:19 32:28]
  wire  _io_cpu_0_stop_fetch_T = cpu_state == 2'h2; // @[src/main/scala/nulctrl/NulCtrlMP.scala 57:37]
  wire  _io_cpu_0_stop_fetch_T_1 = cpu_state == 2'h1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 57:62]
  reg [4:0] state; // @[src/main/scala/nulctrl/NulCtrlMP.scala 103:24]
  reg [9:0] trans_bytes; // @[src/main/scala/nulctrl/NulCtrlMP.scala 104:30]
  reg [9:0] trans_pos; // @[src/main/scala/nulctrl/NulCtrlMP.scala 105:28]
  reg [5:0] errno; // @[src/main/scala/nulctrl/NulCtrlMP.scala 107:24]
  wire  inited = state != 5'h0 & state != 5'h1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 108:46]
  wire  errored = state == 5'h7; // @[src/main/scala/nulctrl/NulCtrlMP.scala 109:26]
  wire [1:0] io_dbg_sta_hi = {inited,errored}; // @[src/main/scala/nulctrl/NulCtrlMP.scala 110:22]
  reg [4:0] opcode; // @[src/main/scala/nulctrl/NulCtrlMP.scala 112:25]
  reg [2:0] opoff; // @[src/main/scala/nulctrl/NulCtrlMP.scala 113:24]
  reg [7:0] oparg_2; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
  reg [7:0] oparg_3; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
  reg [7:0] oparg_4; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
  reg [7:0] oparg_5; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
  reg [7:0] oparg_6; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
  reg [7:0] oparg_7; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
  reg [7:0] oparg_8; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
  reg [7:0] oparg_9; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
  reg [7:0] oparg_10; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
  reg [7:0] oparg_11; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
  reg [7:0] oparg_12; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
  reg [7:0] oparg_13; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
  reg [7:0] oparg_14; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
  reg [7:0] oparg_15; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
  reg [7:0] retarg_0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
  reg [7:0] retarg_1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
  reg [7:0] retarg_2; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
  reg [7:0] retarg_3; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
  reg [7:0] retarg_4; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
  reg [7:0] retarg_5; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
  reg [7:0] retarg_6; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
  reg [7:0] retarg_7; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
  reg [7:0] retarg_8; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
  reg [7:0] retarg_9; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
  reg [7:0] retarg_10; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
  reg [7:0] retarg_11; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
  reg [7:0] retarg_12; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
  reg [7:0] retarg_13; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
  wire [4:0] _GEN_3 = state == 5'h0 & io_cpu_0_inited ? 5'h1 : state; // @[src/main/scala/nulctrl/NulCtrlMP.scala 116:55 117:15 103:24]
  wire [1:0] _GEN_4 = state == 5'h0 & io_cpu_0_inited ? 2'h1 : _GEN_2; // @[src/main/scala/nulctrl/NulCtrlMP.scala 116:55 118:19]
  reg [3:0] sleep_cnt; // @[src/main/scala/nulctrl/NulCtrlMP.scala 121:28]
  wire [3:0] _sleep_cnt_T_1 = sleep_cnt + 4'h1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 123:32]
  wire [4:0] _GEN_5 = sleep_cnt == 4'hf ? 5'h2 : _GEN_3; // @[src/main/scala/nulctrl/NulCtrlMP.scala 124:34 125:19]
  wire [4:0] _GEN_7 = state == 5'h1f ? _GEN_5 : _GEN_3; // @[src/main/scala/nulctrl/NulCtrlMP.scala 122:33]
  wire  _T_7 = state == 5'h2; // @[src/main/scala/nulctrl/NulCtrlMP.scala 129:16]
  wire [4:0] rxop = io_rx_bits[4:0]; // @[src/main/scala/nulctrl/NulCtrlMP.scala 132:34]
  wire [2:0] rxoff = io_rx_bits[7:5]; // @[src/main/scala/nulctrl/NulCtrlMP.scala 133:35]
  wire [2:0] _GEN_8 = rxop == 5'h0 | rxop == 5'h10 ? 3'h4 : 3'h7; // @[src/main/scala/nulctrl/NulCtrlMP.scala 155:67 156:23 159:23]
  wire [9:0] _GEN_9 = rxop == 5'h0 | rxop == 5'h10 ? 10'h1 : trans_bytes; // @[src/main/scala/nulctrl/NulCtrlMP.scala 155:67 157:29 104:30]
  wire [5:0] _GEN_10 = rxop == 5'h0 | rxop == 5'h10 ? errno : {{1'd0}, rxop}; // @[src/main/scala/nulctrl/NulCtrlMP.scala 107:24 155:67 160:23]
  wire [9:0] _GEN_11 = rxop == 5'hb ? 10'h10 : _GEN_9; // @[src/main/scala/nulctrl/NulCtrlMP.scala 153:46 154:29]
  wire [2:0] _GEN_12 = rxop == 5'hb ? 3'h3 : _GEN_8; // @[src/main/scala/nulctrl/NulCtrlMP.scala 137:19 153:46]
  wire [5:0] _GEN_13 = rxop == 5'hb ? errno : _GEN_10; // @[src/main/scala/nulctrl/NulCtrlMP.scala 107:24 153:46]
  wire [9:0] _GEN_14 = rxop == 5'h9 ? 10'hc : _GEN_11; // @[src/main/scala/nulctrl/NulCtrlMP.scala 151:46 152:29]
  wire [2:0] _GEN_15 = rxop == 5'h9 ? 3'h3 : _GEN_12; // @[src/main/scala/nulctrl/NulCtrlMP.scala 137:19 151:46]
  wire [5:0] _GEN_16 = rxop == 5'h9 ? errno : _GEN_13; // @[src/main/scala/nulctrl/NulCtrlMP.scala 107:24 151:46]
  wire [9:0] _GEN_17 = rxop == 5'h3 ? 10'h9 : _GEN_14; // @[src/main/scala/nulctrl/NulCtrlMP.scala 149:44 150:29]
  wire [2:0] _GEN_18 = rxop == 5'h3 ? 3'h3 : _GEN_15; // @[src/main/scala/nulctrl/NulCtrlMP.scala 137:19 149:44]
  wire [5:0] _GEN_19 = rxop == 5'h3 ? errno : _GEN_16; // @[src/main/scala/nulctrl/NulCtrlMP.scala 107:24 149:44]
  wire [9:0] _GEN_20 = rxop == 5'h4 | rxop == 5'ha ? 10'h8 : _GEN_17; // @[src/main/scala/nulctrl/NulCtrlMP.scala 147:70 148:29]
  wire [2:0] _GEN_21 = rxop == 5'h4 | rxop == 5'ha ? 3'h3 : _GEN_18; // @[src/main/scala/nulctrl/NulCtrlMP.scala 137:19 147:70]
  wire [5:0] _GEN_22 = rxop == 5'h4 | rxop == 5'ha ? errno : _GEN_19; // @[src/main/scala/nulctrl/NulCtrlMP.scala 107:24 147:70]
  wire [9:0] _GEN_23 = rxop == 5'hc | rxop == 5'he | rxop == 5'h14 ? 10'h7 : _GEN_20; // @[src/main/scala/nulctrl/NulCtrlMP.scala 145:93 146:29]
  wire [2:0] _GEN_24 = rxop == 5'hc | rxop == 5'he | rxop == 5'h14 ? 3'h3 : _GEN_21; // @[src/main/scala/nulctrl/NulCtrlMP.scala 137:19 145:93]
  wire [5:0] _GEN_25 = rxop == 5'hc | rxop == 5'he | rxop == 5'h14 ? errno : _GEN_22; // @[src/main/scala/nulctrl/NulCtrlMP.scala 107:24 145:93]
  wire [9:0] _GEN_26 = rxop == 5'h1e ? 10'h6 : _GEN_23; // @[src/main/scala/nulctrl/NulCtrlMP.scala 143:45 144:29]
  wire [2:0] _GEN_27 = rxop == 5'h1e ? 3'h3 : _GEN_24; // @[src/main/scala/nulctrl/NulCtrlMP.scala 137:19 143:45]
  wire [5:0] _GEN_28 = rxop == 5'h1e ? errno : _GEN_25; // @[src/main/scala/nulctrl/NulCtrlMP.scala 107:24 143:45]
  wire [9:0] _GEN_29 = rxop == 5'h8 ? 10'h4 : _GEN_26; // @[src/main/scala/nulctrl/NulCtrlMP.scala 141:46 142:29]
  wire [2:0] _GEN_30 = rxop == 5'h8 ? 3'h3 : _GEN_27; // @[src/main/scala/nulctrl/NulCtrlMP.scala 137:19 141:46]
  wire [5:0] _GEN_31 = rxop == 5'h8 ? errno : _GEN_28; // @[src/main/scala/nulctrl/NulCtrlMP.scala 107:24 141:46]
  wire [9:0] _GEN_32 = rxop == 5'h1 | rxop == 5'h5 | rxop == 5'h7 | rxop == 5'h11 ? 10'h2 : _GEN_29; // @[src/main/scala/nulctrl/NulCtrlMP.scala 139:109 140:29]
  wire [2:0] _GEN_33 = rxop == 5'h1 | rxop == 5'h5 | rxop == 5'h7 | rxop == 5'h11 ? 3'h3 : _GEN_30; // @[src/main/scala/nulctrl/NulCtrlMP.scala 139:109 137:19]
  wire [9:0] _GEN_37 = io_rx_valid ? 10'h1 : trans_pos; // @[src/main/scala/nulctrl/NulCtrlMP.scala 131:27 136:23 105:28]
  wire [4:0] _GEN_38 = io_rx_valid ? {{2'd0}, _GEN_33} : _GEN_7; // @[src/main/scala/nulctrl/NulCtrlMP.scala 131:27]
  wire [9:0] _GEN_39 = io_rx_valid ? _GEN_32 : trans_bytes; // @[src/main/scala/nulctrl/NulCtrlMP.scala 131:27 104:30]
  wire [9:0] _GEN_44 = state == 5'h2 ? _GEN_37 : trans_pos; // @[src/main/scala/nulctrl/NulCtrlMP.scala 105:28 129:37]
  wire [4:0] _GEN_45 = state == 5'h2 ? _GEN_38 : _GEN_7; // @[src/main/scala/nulctrl/NulCtrlMP.scala 129:37]
  wire [9:0] _GEN_46 = state == 5'h2 ? _GEN_39 : trans_bytes; // @[src/main/scala/nulctrl/NulCtrlMP.scala 104:30 129:37]
  wire  _T_31 = state == 5'h3; // @[src/main/scala/nulctrl/NulCtrlMP.scala 165:16]
  wire [7:0] _GEN_50 = 4'h2 == trans_pos[3:0] ? io_rx_bits : oparg_2; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 168:{30,30}]
  wire [7:0] _GEN_51 = 4'h3 == trans_pos[3:0] ? io_rx_bits : oparg_3; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 168:{30,30}]
  wire [7:0] _GEN_52 = 4'h4 == trans_pos[3:0] ? io_rx_bits : oparg_4; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 168:{30,30}]
  wire [7:0] _GEN_53 = 4'h5 == trans_pos[3:0] ? io_rx_bits : oparg_5; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 168:{30,30}]
  wire [7:0] _GEN_54 = 4'h6 == trans_pos[3:0] ? io_rx_bits : oparg_6; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 168:{30,30}]
  wire [7:0] _GEN_55 = 4'h7 == trans_pos[3:0] ? io_rx_bits : oparg_7; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 168:{30,30}]
  wire [7:0] _GEN_56 = 4'h8 == trans_pos[3:0] ? io_rx_bits : oparg_8; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 168:{30,30}]
  wire [7:0] _GEN_57 = 4'h9 == trans_pos[3:0] ? io_rx_bits : oparg_9; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 168:{30,30}]
  wire [7:0] _GEN_58 = 4'ha == trans_pos[3:0] ? io_rx_bits : oparg_10; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 168:{30,30}]
  wire [7:0] _GEN_59 = 4'hb == trans_pos[3:0] ? io_rx_bits : oparg_11; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 168:{30,30}]
  wire [7:0] _GEN_60 = 4'hc == trans_pos[3:0] ? io_rx_bits : oparg_12; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 168:{30,30}]
  wire [7:0] _GEN_61 = 4'hd == trans_pos[3:0] ? io_rx_bits : oparg_13; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 168:{30,30}]
  wire [7:0] _GEN_62 = 4'he == trans_pos[3:0] ? io_rx_bits : oparg_14; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 168:{30,30}]
  wire [7:0] _GEN_63 = 4'hf == trans_pos[3:0] ? io_rx_bits : oparg_15; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 168:{30,30}]
  wire [9:0] _T_34 = trans_pos + 10'h1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 169:28]
  wire  _T_35 = _T_34 == trans_bytes; // @[src/main/scala/nulctrl/NulCtrlMP.scala 169:34]
  wire [9:0] _GEN_64 = _T_34 == trans_bytes ? 10'h0 : _T_34; // @[src/main/scala/nulctrl/NulCtrlMP.scala 169:51 170:27 174:27]
  wire [9:0] _GEN_65 = _T_34 == trans_bytes ? 10'h0 : _GEN_46; // @[src/main/scala/nulctrl/NulCtrlMP.scala 169:51 171:29]
  wire [4:0] _GEN_66 = _T_34 == trans_bytes ? 5'h4 : _GEN_45; // @[src/main/scala/nulctrl/NulCtrlMP.scala 169:51 172:23]
  wire [7:0] _GEN_69 = io_rx_valid ? _GEN_50 : oparg_2; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 167:27]
  wire [7:0] _GEN_70 = io_rx_valid ? _GEN_51 : oparg_3; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 167:27]
  wire [7:0] _GEN_71 = io_rx_valid ? _GEN_52 : oparg_4; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 167:27]
  wire [7:0] _GEN_72 = io_rx_valid ? _GEN_53 : oparg_5; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 167:27]
  wire [7:0] _GEN_73 = io_rx_valid ? _GEN_54 : oparg_6; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 167:27]
  wire [7:0] _GEN_74 = io_rx_valid ? _GEN_55 : oparg_7; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 167:27]
  wire [7:0] _GEN_75 = io_rx_valid ? _GEN_56 : oparg_8; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 167:27]
  wire [7:0] _GEN_76 = io_rx_valid ? _GEN_57 : oparg_9; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 167:27]
  wire [7:0] _GEN_77 = io_rx_valid ? _GEN_58 : oparg_10; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 167:27]
  wire [7:0] _GEN_78 = io_rx_valid ? _GEN_59 : oparg_11; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 167:27]
  wire [7:0] _GEN_79 = io_rx_valid ? _GEN_60 : oparg_12; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 167:27]
  wire [7:0] _GEN_80 = io_rx_valid ? _GEN_61 : oparg_13; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 167:27]
  wire [7:0] _GEN_81 = io_rx_valid ? _GEN_62 : oparg_14; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 167:27]
  wire [7:0] _GEN_82 = io_rx_valid ? _GEN_63 : oparg_15; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 167:27]
  wire [9:0] _GEN_83 = io_rx_valid ? _GEN_64 : _GEN_44; // @[src/main/scala/nulctrl/NulCtrlMP.scala 167:27]
  wire [9:0] _GEN_84 = io_rx_valid ? _GEN_65 : _GEN_46; // @[src/main/scala/nulctrl/NulCtrlMP.scala 167:27]
  wire [4:0] _GEN_85 = io_rx_valid ? _GEN_66 : _GEN_45; // @[src/main/scala/nulctrl/NulCtrlMP.scala 167:27]
  wire  _GEN_86 = state == 5'h3 | _T_7; // @[src/main/scala/nulctrl/NulCtrlMP.scala 165:36 166:21]
  wire [7:0] _GEN_89 = state == 5'h3 ? _GEN_69 : oparg_2; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 165:36]
  wire [7:0] _GEN_90 = state == 5'h3 ? _GEN_70 : oparg_3; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 165:36]
  wire [7:0] _GEN_91 = state == 5'h3 ? _GEN_71 : oparg_4; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 165:36]
  wire [7:0] _GEN_92 = state == 5'h3 ? _GEN_72 : oparg_5; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 165:36]
  wire [7:0] _GEN_93 = state == 5'h3 ? _GEN_73 : oparg_6; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 165:36]
  wire [7:0] _GEN_94 = state == 5'h3 ? _GEN_74 : oparg_7; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 165:36]
  wire [7:0] _GEN_95 = state == 5'h3 ? _GEN_75 : oparg_8; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 165:36]
  wire [7:0] _GEN_96 = state == 5'h3 ? _GEN_76 : oparg_9; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 165:36]
  wire [7:0] _GEN_97 = state == 5'h3 ? _GEN_77 : oparg_10; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 165:36]
  wire [7:0] _GEN_98 = state == 5'h3 ? _GEN_78 : oparg_11; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 165:36]
  wire [7:0] _GEN_99 = state == 5'h3 ? _GEN_79 : oparg_12; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 165:36]
  wire [7:0] _GEN_100 = state == 5'h3 ? _GEN_80 : oparg_13; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 165:36]
  wire [7:0] _GEN_101 = state == 5'h3 ? _GEN_81 : oparg_14; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 165:36]
  wire [7:0] _GEN_102 = state == 5'h3 ? _GEN_82 : oparg_15; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24 165:36]
  wire [9:0] _GEN_103 = state == 5'h3 ? _GEN_83 : _GEN_44; // @[src/main/scala/nulctrl/NulCtrlMP.scala 165:36]
  wire [9:0] _GEN_104 = state == 5'h3 ? _GEN_84 : _GEN_46; // @[src/main/scala/nulctrl/NulCtrlMP.scala 165:36]
  wire [4:0] _GEN_105 = state == 5'h3 ? _GEN_85 : _GEN_45; // @[src/main/scala/nulctrl/NulCtrlMP.scala 165:36]
  wire [3:0] _GEN_106 = _io_cpu_0_stop_fetch_T_1 | _io_cpu_0_stop_fetch_T ? 4'hb : 4'h5; // @[src/main/scala/nulctrl/NulCtrlMP.scala 182:15 191:71 192:27]
  wire [4:0] _GEN_107 = 5'h1e == opcode ? 5'h17 : 5'h5; // @[src/main/scala/nulctrl/NulCtrlMP.scala 182:15 183:24 216:36]
  wire [7:0] _GEN_108 = 5'h11 == opcode ? user_clk[7:0] : retarg_0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25 213:31]
  wire [7:0] _GEN_109 = 5'h11 == opcode ? user_clk[15:8] : retarg_1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25 213:31]
  wire [7:0] _GEN_110 = 5'h11 == opcode ? user_clk[23:16] : retarg_2; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25 213:31]
  wire [7:0] _GEN_111 = 5'h11 == opcode ? user_clk[31:24] : retarg_3; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25 213:31]
  wire [7:0] _GEN_112 = 5'h11 == opcode ? user_clk[39:32] : retarg_4; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25 213:31]
  wire [7:0] _GEN_113 = 5'h11 == opcode ? user_clk[47:40] : retarg_5; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25 213:31]
  wire [7:0] _GEN_114 = 5'h11 == opcode ? user_clk[55:48] : retarg_6; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25 213:31]
  wire [7:0] _GEN_115 = 5'h11 == opcode ? user_clk[63:56] : retarg_7; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25 213:31]
  wire [4:0] _GEN_116 = 5'h11 == opcode ? 5'h5 : _GEN_107; // @[src/main/scala/nulctrl/NulCtrlMP.scala 182:15 183:24]
  wire [7:0] _GEN_117 = 5'h10 == opcode ? global_clk[7:0] : _GEN_108; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 208:31]
  wire [7:0] _GEN_118 = 5'h10 == opcode ? global_clk[15:8] : _GEN_109; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 208:31]
  wire [7:0] _GEN_119 = 5'h10 == opcode ? global_clk[23:16] : _GEN_110; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 208:31]
  wire [7:0] _GEN_120 = 5'h10 == opcode ? global_clk[31:24] : _GEN_111; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 208:31]
  wire [7:0] _GEN_121 = 5'h10 == opcode ? global_clk[39:32] : _GEN_112; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 208:31]
  wire [7:0] _GEN_122 = 5'h10 == opcode ? global_clk[47:40] : _GEN_113; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 208:31]
  wire [7:0] _GEN_123 = 5'h10 == opcode ? global_clk[55:48] : _GEN_114; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 208:31]
  wire [7:0] _GEN_124 = 5'h10 == opcode ? global_clk[63:56] : _GEN_115; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 208:31]
  wire [4:0] _GEN_125 = 5'h10 == opcode ? 5'h5 : _GEN_116; // @[src/main/scala/nulctrl/NulCtrlMP.scala 182:15 183:24]
  wire [4:0] _GEN_126 = 5'he == opcode ? 5'h14 : _GEN_125; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 205:36]
  wire [7:0] _GEN_127 = 5'he == opcode ? retarg_0 : _GEN_117; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_128 = 5'he == opcode ? retarg_1 : _GEN_118; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_129 = 5'he == opcode ? retarg_2 : _GEN_119; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_130 = 5'he == opcode ? retarg_3 : _GEN_120; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_131 = 5'he == opcode ? retarg_4 : _GEN_121; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_132 = 5'he == opcode ? retarg_5 : _GEN_122; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_133 = 5'he == opcode ? retarg_6 : _GEN_123; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_134 = 5'he == opcode ? retarg_7 : _GEN_124; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [4:0] _GEN_135 = 5'h14 == opcode ? 5'h13 : _GEN_126; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 203:23]
  wire [7:0] _GEN_136 = 5'h14 == opcode ? retarg_0 : _GEN_127; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_137 = 5'h14 == opcode ? retarg_1 : _GEN_128; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_138 = 5'h14 == opcode ? retarg_2 : _GEN_129; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_139 = 5'h14 == opcode ? retarg_3 : _GEN_130; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_140 = 5'h14 == opcode ? retarg_4 : _GEN_131; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_141 = 5'h14 == opcode ? retarg_5 : _GEN_132; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_142 = 5'h14 == opcode ? retarg_6 : _GEN_133; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_143 = 5'h14 == opcode ? retarg_7 : _GEN_134; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [4:0] _GEN_144 = 5'hc == opcode ? 5'h12 : _GEN_135; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 201:36]
  wire [7:0] _GEN_145 = 5'hc == opcode ? retarg_0 : _GEN_136; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_146 = 5'hc == opcode ? retarg_1 : _GEN_137; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_147 = 5'hc == opcode ? retarg_2 : _GEN_138; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_148 = 5'hc == opcode ? retarg_3 : _GEN_139; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_149 = 5'hc == opcode ? retarg_4 : _GEN_140; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_150 = 5'hc == opcode ? retarg_5 : _GEN_141; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_151 = 5'hc == opcode ? retarg_6 : _GEN_142; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_152 = 5'hc == opcode ? retarg_7 : _GEN_143; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [4:0] _GEN_153 = 5'hb == opcode ? 5'h11 : _GEN_144; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 200:37]
  wire [7:0] _GEN_154 = 5'hb == opcode ? retarg_0 : _GEN_145; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_155 = 5'hb == opcode ? retarg_1 : _GEN_146; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_156 = 5'hb == opcode ? retarg_2 : _GEN_147; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_157 = 5'hb == opcode ? retarg_3 : _GEN_148; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_158 = 5'hb == opcode ? retarg_4 : _GEN_149; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_159 = 5'hb == opcode ? retarg_5 : _GEN_150; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_160 = 5'hb == opcode ? retarg_6 : _GEN_151; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_161 = 5'hb == opcode ? retarg_7 : _GEN_152; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [4:0] _GEN_162 = 5'ha == opcode ? 5'h10 : _GEN_153; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 199:37]
  wire [7:0] _GEN_163 = 5'ha == opcode ? retarg_0 : _GEN_154; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_164 = 5'ha == opcode ? retarg_1 : _GEN_155; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_165 = 5'ha == opcode ? retarg_2 : _GEN_156; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_166 = 5'ha == opcode ? retarg_3 : _GEN_157; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_167 = 5'ha == opcode ? retarg_4 : _GEN_158; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_168 = 5'ha == opcode ? retarg_5 : _GEN_159; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_169 = 5'ha == opcode ? retarg_6 : _GEN_160; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_170 = 5'ha == opcode ? retarg_7 : _GEN_161; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [4:0] _GEN_171 = 5'h9 == opcode ? 5'hf : _GEN_162; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 198:37]
  wire [7:0] _GEN_172 = 5'h9 == opcode ? retarg_0 : _GEN_163; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_173 = 5'h9 == opcode ? retarg_1 : _GEN_164; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_174 = 5'h9 == opcode ? retarg_2 : _GEN_165; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_175 = 5'h9 == opcode ? retarg_3 : _GEN_166; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_176 = 5'h9 == opcode ? retarg_4 : _GEN_167; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_177 = 5'h9 == opcode ? retarg_5 : _GEN_168; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_178 = 5'h9 == opcode ? retarg_6 : _GEN_169; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_179 = 5'h9 == opcode ? retarg_7 : _GEN_170; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [4:0] _GEN_180 = 5'h8 == opcode ? 5'he : _GEN_171; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 197:37]
  wire [7:0] _GEN_181 = 5'h8 == opcode ? retarg_0 : _GEN_172; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_182 = 5'h8 == opcode ? retarg_1 : _GEN_173; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_183 = 5'h8 == opcode ? retarg_2 : _GEN_174; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_184 = 5'h8 == opcode ? retarg_3 : _GEN_175; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_185 = 5'h8 == opcode ? retarg_4 : _GEN_176; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_186 = 5'h8 == opcode ? retarg_5 : _GEN_177; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_187 = 5'h8 == opcode ? retarg_6 : _GEN_178; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_188 = 5'h8 == opcode ? retarg_7 : _GEN_179; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [4:0] _GEN_189 = 5'h7 == opcode ? 5'h16 : _GEN_180; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 196:37]
  wire [7:0] _GEN_190 = 5'h7 == opcode ? retarg_0 : _GEN_181; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_191 = 5'h7 == opcode ? retarg_1 : _GEN_182; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_192 = 5'h7 == opcode ? retarg_2 : _GEN_183; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_193 = 5'h7 == opcode ? retarg_3 : _GEN_184; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_194 = 5'h7 == opcode ? retarg_4 : _GEN_185; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_195 = 5'h7 == opcode ? retarg_5 : _GEN_186; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_196 = 5'h7 == opcode ? retarg_6 : _GEN_187; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_197 = 5'h7 == opcode ? retarg_7 : _GEN_188; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [4:0] _GEN_198 = 5'h5 == opcode ? 5'hc : _GEN_189; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 195:36]
  wire [7:0] _GEN_199 = 5'h5 == opcode ? retarg_0 : _GEN_190; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_200 = 5'h5 == opcode ? retarg_1 : _GEN_191; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_201 = 5'h5 == opcode ? retarg_2 : _GEN_192; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_202 = 5'h5 == opcode ? retarg_3 : _GEN_193; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_203 = 5'h5 == opcode ? retarg_4 : _GEN_194; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_204 = 5'h5 == opcode ? retarg_5 : _GEN_195; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_205 = 5'h5 == opcode ? retarg_6 : _GEN_196; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_206 = 5'h5 == opcode ? retarg_7 : _GEN_197; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [4:0] _GEN_207 = 5'h4 == opcode ? {{1'd0}, _GEN_106} : _GEN_198; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24]
  wire [7:0] _GEN_208 = 5'h4 == opcode ? retarg_0 : _GEN_199; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_209 = 5'h4 == opcode ? retarg_1 : _GEN_200; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_210 = 5'h4 == opcode ? retarg_2 : _GEN_201; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_211 = 5'h4 == opcode ? retarg_3 : _GEN_202; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_212 = 5'h4 == opcode ? retarg_4 : _GEN_203; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_213 = 5'h4 == opcode ? retarg_5 : _GEN_204; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_214 = 5'h4 == opcode ? retarg_6 : _GEN_205; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_215 = 5'h4 == opcode ? retarg_7 : _GEN_206; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [4:0] _GEN_216 = 5'h3 == opcode ? 5'ha : _GEN_207; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 189:35]
  wire [7:0] _GEN_217 = 5'h3 == opcode ? retarg_0 : _GEN_208; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_218 = 5'h3 == opcode ? retarg_1 : _GEN_209; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_219 = 5'h3 == opcode ? retarg_2 : _GEN_210; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_220 = 5'h3 == opcode ? retarg_3 : _GEN_211; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_221 = 5'h3 == opcode ? retarg_4 : _GEN_212; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_222 = 5'h3 == opcode ? retarg_5 : _GEN_213; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_223 = 5'h3 == opcode ? retarg_6 : _GEN_214; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_224 = 5'h3 == opcode ? retarg_7 : _GEN_215; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [1:0] _GEN_226 = 5'h1 == opcode ? 2'h1 : _GEN_4; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 187:27]
  wire [4:0] _GEN_227 = 5'h1 == opcode ? 5'h5 : _GEN_216; // @[src/main/scala/nulctrl/NulCtrlMP.scala 182:15 183:24]
  wire [7:0] _GEN_228 = 5'h1 == opcode ? retarg_0 : _GEN_217; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_229 = 5'h1 == opcode ? retarg_1 : _GEN_218; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_230 = 5'h1 == opcode ? retarg_2 : _GEN_219; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_231 = 5'h1 == opcode ? retarg_3 : _GEN_220; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_232 = 5'h1 == opcode ? retarg_4 : _GEN_221; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_233 = 5'h1 == opcode ? retarg_5 : _GEN_222; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_234 = 5'h1 == opcode ? retarg_6 : _GEN_223; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_235 = 5'h1 == opcode ? retarg_7 : _GEN_224; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [4:0] _GEN_236 = 5'h0 == opcode ? 5'h8 : _GEN_227; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 184:36]
  wire  _GEN_237 = 5'h0 == opcode ? 1'h0 : 5'h1 == opcode; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 33:21]
  wire [1:0] _GEN_238 = 5'h0 == opcode ? _GEN_4 : _GEN_226; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24]
  wire [7:0] _GEN_239 = 5'h0 == opcode ? retarg_0 : _GEN_228; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_240 = 5'h0 == opcode ? retarg_1 : _GEN_229; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_241 = 5'h0 == opcode ? retarg_2 : _GEN_230; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_242 = 5'h0 == opcode ? retarg_3 : _GEN_231; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_243 = 5'h0 == opcode ? retarg_4 : _GEN_232; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_244 = 5'h0 == opcode ? retarg_5 : _GEN_233; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_245 = 5'h0 == opcode ? retarg_6 : _GEN_234; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [7:0] _GEN_246 = 5'h0 == opcode ? retarg_7 : _GEN_235; // @[src/main/scala/nulctrl/NulCtrlMP.scala 183:24 115:25]
  wire [9:0] _GEN_279 = _T_31 & io_rx_valid ? _T_34 : _GEN_103; // @[src/main/scala/nulctrl/NulCtrlMP.scala 218:57 220:19]
  wire [9:0] _GEN_280 = state == 5'h4 ? 10'h1 : _GEN_104; // @[src/main/scala/nulctrl/NulCtrlMP.scala 179:33 180:21]
  wire [9:0] _GEN_281 = state == 5'h4 ? 10'h1 : _GEN_279; // @[src/main/scala/nulctrl/NulCtrlMP.scala 179:33 181:19]
  wire [4:0] _GEN_282 = state == 5'h4 ? _GEN_236 : _GEN_105; // @[src/main/scala/nulctrl/NulCtrlMP.scala 179:33]
  wire [1:0] _GEN_284 = state == 5'h4 ? _GEN_238 : _GEN_4; // @[src/main/scala/nulctrl/NulCtrlMP.scala 179:33]
  wire [7:0] _GEN_285 = state == 5'h4 ? _GEN_239 : retarg_0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25 179:33]
  wire [7:0] _GEN_286 = state == 5'h4 ? _GEN_240 : retarg_1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25 179:33]
  wire [7:0] _GEN_287 = state == 5'h4 ? _GEN_241 : retarg_2; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25 179:33]
  wire [7:0] _GEN_288 = state == 5'h4 ? _GEN_242 : retarg_3; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25 179:33]
  wire [7:0] _GEN_289 = state == 5'h4 ? _GEN_243 : retarg_4; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25 179:33]
  wire [7:0] _GEN_290 = state == 5'h4 ? _GEN_244 : retarg_5; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25 179:33]
  wire [7:0] _GEN_291 = state == 5'h4 ? _GEN_245 : retarg_6; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25 179:33]
  wire [7:0] _GEN_292 = state == 5'h4 ? _GEN_246 : retarg_7; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25 179:33]
  wire  _T_59 = state == 5'h5; // @[src/main/scala/nulctrl/NulCtrlMP.scala 223:16]
  wire [7:0] _io_tx_bits_T = {opoff,opcode}; // @[src/main/scala/nulctrl/NulCtrlMP.scala 225:26]
  wire [3:0] _GEN_309 = opcode == 5'h8 | opcode == 5'ha | opcode == 5'h10 | opcode == 5'h11 ? 4'h8 : 4'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 231:123 232:29 235:29]
  wire [4:0] _GEN_310 = opcode == 5'h8 | opcode == 5'ha | opcode == 5'h10 | opcode == 5'h11 ? 5'h6 : 5'h1f; // @[src/main/scala/nulctrl/NulCtrlMP.scala 231:123 233:23 236:23]
  wire [3:0] _GEN_311 = opcode == 5'h0 ? 4'he : _GEN_309; // @[src/main/scala/nulctrl/NulCtrlMP.scala 228:41 229:29]
  wire [4:0] _GEN_312 = opcode == 5'h0 ? 5'h6 : _GEN_310; // @[src/main/scala/nulctrl/NulCtrlMP.scala 228:41 230:23]
  wire [9:0] _GEN_313 = io_tx_ready ? {{6'd0}, _GEN_311} : _GEN_280; // @[src/main/scala/nulctrl/NulCtrlMP.scala 227:27]
  wire [4:0] _GEN_314 = io_tx_ready ? _GEN_312 : _GEN_282; // @[src/main/scala/nulctrl/NulCtrlMP.scala 227:27]
  wire [7:0] _GEN_316 = state == 5'h5 ? _io_tx_bits_T : 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 223:37 225:20 25:16]
  wire [9:0] _GEN_317 = state == 5'h5 ? 10'h0 : _GEN_281; // @[src/main/scala/nulctrl/NulCtrlMP.scala 223:37 226:19]
  wire [9:0] _GEN_318 = state == 5'h5 ? _GEN_313 : _GEN_280; // @[src/main/scala/nulctrl/NulCtrlMP.scala 223:37]
  wire [4:0] _GEN_319 = state == 5'h5 ? _GEN_314 : _GEN_282; // @[src/main/scala/nulctrl/NulCtrlMP.scala 223:37]
  wire [7:0] _GEN_321 = 4'h1 == trans_pos[3:0] ? retarg_1 : retarg_0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 243:{20,20}]
  wire [7:0] _GEN_322 = 4'h2 == trans_pos[3:0] ? retarg_2 : _GEN_321; // @[src/main/scala/nulctrl/NulCtrlMP.scala 243:{20,20}]
  wire [7:0] _GEN_323 = 4'h3 == trans_pos[3:0] ? retarg_3 : _GEN_322; // @[src/main/scala/nulctrl/NulCtrlMP.scala 243:{20,20}]
  wire [7:0] _GEN_324 = 4'h4 == trans_pos[3:0] ? retarg_4 : _GEN_323; // @[src/main/scala/nulctrl/NulCtrlMP.scala 243:{20,20}]
  wire [7:0] _GEN_325 = 4'h5 == trans_pos[3:0] ? retarg_5 : _GEN_324; // @[src/main/scala/nulctrl/NulCtrlMP.scala 243:{20,20}]
  wire [7:0] _GEN_326 = 4'h6 == trans_pos[3:0] ? retarg_6 : _GEN_325; // @[src/main/scala/nulctrl/NulCtrlMP.scala 243:{20,20}]
  wire [7:0] _GEN_327 = 4'h7 == trans_pos[3:0] ? retarg_7 : _GEN_326; // @[src/main/scala/nulctrl/NulCtrlMP.scala 243:{20,20}]
  wire [7:0] _GEN_328 = 4'h8 == trans_pos[3:0] ? retarg_8 : _GEN_327; // @[src/main/scala/nulctrl/NulCtrlMP.scala 243:{20,20}]
  wire [7:0] _GEN_329 = 4'h9 == trans_pos[3:0] ? retarg_9 : _GEN_328; // @[src/main/scala/nulctrl/NulCtrlMP.scala 243:{20,20}]
  wire [7:0] _GEN_330 = 4'ha == trans_pos[3:0] ? retarg_10 : _GEN_329; // @[src/main/scala/nulctrl/NulCtrlMP.scala 243:{20,20}]
  wire [7:0] _GEN_331 = 4'hb == trans_pos[3:0] ? retarg_11 : _GEN_330; // @[src/main/scala/nulctrl/NulCtrlMP.scala 243:{20,20}]
  wire [7:0] _GEN_332 = 4'hc == trans_pos[3:0] ? retarg_12 : _GEN_331; // @[src/main/scala/nulctrl/NulCtrlMP.scala 243:{20,20}]
  wire [7:0] _GEN_333 = 4'hd == trans_pos[3:0] ? retarg_13 : _GEN_332; // @[src/main/scala/nulctrl/NulCtrlMP.scala 243:{20,20}]
  wire [7:0] _GEN_334 = 4'he == trans_pos[3:0] ? 8'h0 : _GEN_333; // @[src/main/scala/nulctrl/NulCtrlMP.scala 243:{20,20}]
  wire [7:0] _GEN_335 = 4'hf == trans_pos[3:0] ? 8'h0 : _GEN_334; // @[src/main/scala/nulctrl/NulCtrlMP.scala 243:{20,20}]
  wire [4:0] _GEN_338 = _T_35 ? 5'h1f : _GEN_319; // @[src/main/scala/nulctrl/NulCtrlMP.scala 245:51 248:23]
  wire [4:0] _GEN_341 = io_tx_ready ? _GEN_338 : _GEN_319; // @[src/main/scala/nulctrl/NulCtrlMP.scala 244:27]
  wire  _GEN_342 = state == 5'h6 | _T_59; // @[src/main/scala/nulctrl/NulCtrlMP.scala 241:36 242:21]
  wire [7:0] _GEN_343 = state == 5'h6 ? _GEN_335 : _GEN_316; // @[src/main/scala/nulctrl/NulCtrlMP.scala 241:36 243:20]
  wire [4:0] _GEN_346 = state == 5'h6 ? _GEN_341 : _GEN_319; // @[src/main/scala/nulctrl/NulCtrlMP.scala 241:36]
  wire  _T_72 = state == 5'h8; // @[src/main/scala/nulctrl/NulCtrlMP.scala 255:16]
  wire [7:0] _GEN_347 = _T_72 & _io_cpu_0_stop_fetch_T_1 ? 8'hff : _GEN_285; // @[src/main/scala/nulctrl/NulCtrlMP.scala 259:69 260:19]
  wire [4:0] _GEN_348 = _T_72 & _io_cpu_0_stop_fetch_T_1 ? 5'h5 : _GEN_346; // @[src/main/scala/nulctrl/NulCtrlMP.scala 259:69 261:15]
  wire [7:0] _GEN_349 = state == 5'h8 & event_pending ? 8'h0 : _GEN_347; // @[src/main/scala/nulctrl/NulCtrlMP.scala 255:54 256:19]
  wire [4:0] _GEN_351 = state == 5'h8 & event_pending ? 5'h9 : _GEN_348; // @[src/main/scala/nulctrl/NulCtrlMP.scala 255:54 258:15]
  reg [41:0] cnt; // @[src/main/scala/nulctrl/NulCtrlMP.scala 264:22]
  reg [63:0] regback_0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
  reg [63:0] regback_1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
  reg [63:0] regback_2; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
  reg [63:0] regback_3; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
  reg [63:0] regback_4; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
  reg [63:0] regback_5; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
  reg [63:0] regback_6; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
  reg [63:0] regback_7; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
  reg [63:0] regback_8; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
  wire [42:0] _cnt_T = {cnt, 1'h0}; // @[src/main/scala/nulctrl/NulCtrlMP.scala 340:36]
  wire [42:0] _GEN_352 = cnt[0] ? _cnt_T : {{1'd0}, cnt}; // @[src/main/scala/nulctrl/NulCtrlMP.scala 264:22 340:{22,28}]
  wire  _T_80 = ~io_cpu_0_regacc_busy; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:14]
  wire [42:0] _GEN_353 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_352; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [2:0] _GEN_355 = cnt[1] ? 3'h7 : 3'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 341:22 289:28 36:24]
  wire [63:0] _GEN_356 = cnt[1] ? 64'h1f : 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 341:22 290:30 37:26]
  wire [42:0] _GEN_357 = cnt[1] ? _GEN_353 : _GEN_352; // @[src/main/scala/nulctrl/NulCtrlMP.scala 341:22]
  wire [42:0] _GEN_358 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_357; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire  _GEN_359 = cnt[2] | cnt[1]; // @[src/main/scala/nulctrl/NulCtrlMP.scala 342:22 288:27]
  wire [3:0] _GEN_360 = cnt[2] ? 4'h8 : {{1'd0}, _GEN_355}; // @[src/main/scala/nulctrl/NulCtrlMP.scala 342:22 289:28]
  wire [63:0] _GEN_361 = cnt[2] ? 64'h7fffffffff : _GEN_356; // @[src/main/scala/nulctrl/NulCtrlMP.scala 342:22 290:30]
  wire [42:0] _GEN_362 = cnt[2] ? _GEN_358 : _GEN_357; // @[src/main/scala/nulctrl/NulCtrlMP.scala 342:22]
  wire [42:0] _GEN_363 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_362; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire [29:0] _GEN_365 = cnt[3] ? 30'h3a039073 : 30'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 343:22 314:28 39:24]
  wire [42:0] _GEN_366 = cnt[3] ? _GEN_363 : _GEN_362; // @[src/main/scala/nulctrl/NulCtrlMP.scala 343:22]
  wire [42:0] _GEN_367 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_366; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_368 = cnt[4] | cnt[3]; // @[src/main/scala/nulctrl/NulCtrlMP.scala 344:22 313:24]
  wire [29:0] _GEN_369 = cnt[4] ? 30'h3b041073 : _GEN_365; // @[src/main/scala/nulctrl/NulCtrlMP.scala 344:22 314:28]
  wire [42:0] _GEN_370 = cnt[4] ? _GEN_367 : _GEN_366; // @[src/main/scala/nulctrl/NulCtrlMP.scala 344:22]
  wire [42:0] _GEN_371 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_370; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_372 = cnt[5] | _GEN_368; // @[src/main/scala/nulctrl/NulCtrlMP.scala 345:22 313:24]
  wire [29:0] _GEN_373 = cnt[5] ? 30'h22b7 : _GEN_369; // @[src/main/scala/nulctrl/NulCtrlMP.scala 345:22 314:28]
  wire [42:0] _GEN_374 = cnt[5] ? _GEN_371 : _GEN_370; // @[src/main/scala/nulctrl/NulCtrlMP.scala 345:22]
  wire [42:0] _GEN_375 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_374; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_376 = cnt[6] | _GEN_372; // @[src/main/scala/nulctrl/NulCtrlMP.scala 352:22 313:24]
  wire [29:0] _GEN_377 = cnt[6] ? 30'h3002a073 : _GEN_373; // @[src/main/scala/nulctrl/NulCtrlMP.scala 352:22 314:28]
  wire [42:0] _GEN_378 = cnt[6] ? _GEN_375 : _GEN_374; // @[src/main/scala/nulctrl/NulCtrlMP.scala 352:22]
  wire [42:0] _GEN_379 = ~io_cpu_0_inst64_busy ? _cnt_T : _GEN_378; // @[src/main/scala/nulctrl/NulCtrlMP.scala 321:36 322:17]
  wire [42:0] _GEN_381 = cnt[7] ? _GEN_379 : _GEN_378; // @[src/main/scala/nulctrl/NulCtrlMP.scala 359:22]
  wire [42:0] _GEN_382 = cnt[8] ? 43'h1 : _GEN_381; // @[src/main/scala/nulctrl/NulCtrlMP.scala 360:22 361:17]
  wire [4:0] _GEN_383 = cnt[8] ? 5'h1f : _GEN_351; // @[src/main/scala/nulctrl/NulCtrlMP.scala 360:22 362:19]
  wire [42:0] _GEN_384 = state == 5'h1 ? _GEN_382 : {{1'd0}, cnt}; // @[src/main/scala/nulctrl/NulCtrlMP.scala 264:22 339:35]
  wire  _GEN_385 = state == 5'h1 & _GEN_359; // @[src/main/scala/nulctrl/NulCtrlMP.scala 339:35 35:23]
  wire [3:0] _GEN_386 = state == 5'h1 ? _GEN_360 : 4'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 339:35 36:24]
  wire [63:0] _GEN_387 = state == 5'h1 ? _GEN_361 : 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 339:35 37:26]
  wire  _GEN_388 = state == 5'h1 & _GEN_376; // @[src/main/scala/nulctrl/NulCtrlMP.scala 339:35 38:20]
  wire [29:0] _GEN_389 = state == 5'h1 ? _GEN_377 : 30'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 339:35 39:24]
  wire  _GEN_390 = state == 5'h1 & cnt[7]; // @[src/main/scala/nulctrl/NulCtrlMP.scala 339:35 41:26]
  wire [4:0] _GEN_391 = state == 5'h1 ? _GEN_383 : _GEN_351; // @[src/main/scala/nulctrl/NulCtrlMP.scala 339:35]
  wire [31:0] _T_92 = {oparg_5,oparg_4,oparg_3,oparg_2}; // @[src/main/scala/nulctrl/NulCtrlMP.scala 367:39]
  wire [42:0] _GEN_392 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_384; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_393 = cnt[0] | _GEN_388; // @[src/main/scala/nulctrl/NulCtrlMP.scala 367:22 313:24]
  wire [31:0] _GEN_394 = cnt[0] ? _T_92 : {{2'd0}, _GEN_389}; // @[src/main/scala/nulctrl/NulCtrlMP.scala 367:22 314:28]
  wire [42:0] _GEN_395 = cnt[0] ? _GEN_392 : _GEN_384; // @[src/main/scala/nulctrl/NulCtrlMP.scala 367:22]
  wire [42:0] _GEN_396 = ~io_cpu_0_inst64_busy ? _cnt_T : _GEN_395; // @[src/main/scala/nulctrl/NulCtrlMP.scala 321:36 322:17]
  wire  _GEN_397 = cnt[1] | _GEN_390; // @[src/main/scala/nulctrl/NulCtrlMP.scala 368:22 320:30]
  wire [42:0] _GEN_398 = cnt[1] ? _GEN_396 : _GEN_395; // @[src/main/scala/nulctrl/NulCtrlMP.scala 368:22]
  wire [42:0] _GEN_399 = cnt[2] ? 43'h1 : _GEN_398; // @[src/main/scala/nulctrl/NulCtrlMP.scala 369:22 370:17]
  wire [4:0] _GEN_400 = cnt[2] ? 5'h5 : _GEN_391; // @[src/main/scala/nulctrl/NulCtrlMP.scala 369:22 371:19]
  wire  _GEN_401 = state == 5'h17 ? _GEN_393 : _GEN_388; // @[src/main/scala/nulctrl/NulCtrlMP.scala 366:32]
  wire [31:0] _GEN_402 = state == 5'h17 ? _GEN_394 : {{2'd0}, _GEN_389}; // @[src/main/scala/nulctrl/NulCtrlMP.scala 366:32]
  wire [42:0] _GEN_403 = state == 5'h17 ? _GEN_399 : _GEN_384; // @[src/main/scala/nulctrl/NulCtrlMP.scala 366:32]
  wire  _GEN_404 = state == 5'h17 ? _GEN_397 : _GEN_390; // @[src/main/scala/nulctrl/NulCtrlMP.scala 366:32]
  wire [4:0] _GEN_405 = state == 5'h17 ? _GEN_400 : _GEN_391; // @[src/main/scala/nulctrl/NulCtrlMP.scala 366:32]
  wire [63:0] satp_value = {4'h8,oparg_3,oparg_2,4'h0,oparg_8,oparg_7,oparg_6,oparg_5,oparg_4}; // @[src/main/scala/nulctrl/NulCtrlMP.scala 376:25]
  wire [42:0] _GEN_406 = _T_80 ? _cnt_T : _GEN_403; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_407 = _T_80 ? io_cpu_0_regacc_rdata : regback_0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 274:17 265:26]
  wire [3:0] _GEN_409 = cnt[0] ? 4'h5 : _GEN_386; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_410 = cnt[0] ? _GEN_406 : _GEN_403; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [63:0] _GEN_411 = cnt[0] ? _GEN_407 : regback_0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26 327:32]
  wire [42:0] _GEN_412 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_410; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire  _GEN_413 = cnt[1] | _GEN_385; // @[src/main/scala/nulctrl/NulCtrlMP.scala 390:22 288:27]
  wire [3:0] _GEN_414 = cnt[1] ? 4'h5 : _GEN_409; // @[src/main/scala/nulctrl/NulCtrlMP.scala 390:22 289:28]
  wire [63:0] _GEN_415 = cnt[1] ? satp_value : _GEN_387; // @[src/main/scala/nulctrl/NulCtrlMP.scala 390:22 290:30]
  wire [42:0] _GEN_416 = cnt[1] ? _GEN_412 : _GEN_410; // @[src/main/scala/nulctrl/NulCtrlMP.scala 390:22]
  wire [42:0] _GEN_417 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_416; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_418 = cnt[2] | _GEN_401; // @[src/main/scala/nulctrl/NulCtrlMP.scala 391:22 313:24]
  wire [31:0] _GEN_419 = cnt[2] ? 32'h18029073 : _GEN_402; // @[src/main/scala/nulctrl/NulCtrlMP.scala 391:22 314:28]
  wire [42:0] _GEN_420 = cnt[2] ? _GEN_417 : _GEN_416; // @[src/main/scala/nulctrl/NulCtrlMP.scala 391:22]
  wire [42:0] _GEN_421 = ~io_cpu_0_inst64_busy ? _cnt_T : _GEN_420; // @[src/main/scala/nulctrl/NulCtrlMP.scala 321:36 322:17]
  wire  _GEN_422 = cnt[3] | _GEN_404; // @[src/main/scala/nulctrl/NulCtrlMP.scala 392:22 320:30]
  wire [42:0] _GEN_423 = cnt[3] ? _GEN_421 : _GEN_420; // @[src/main/scala/nulctrl/NulCtrlMP.scala 392:22]
  wire [42:0] _GEN_424 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_423; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire  _GEN_425 = cnt[4] | _GEN_413; // @[src/main/scala/nulctrl/NulCtrlMP.scala 288:27 332:32]
  wire [3:0] _GEN_426 = cnt[4] ? 4'h5 : _GEN_414; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_427 = cnt[4] ? regback_0 : _GEN_415; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_428 = cnt[4] ? _GEN_424 : _GEN_423; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_429 = cnt[5] ? 43'h1 : _GEN_428; // @[src/main/scala/nulctrl/NulCtrlMP.scala 394:22 395:17]
  wire [4:0] _GEN_430 = cnt[5] ? 5'h5 : _GEN_405; // @[src/main/scala/nulctrl/NulCtrlMP.scala 394:22 396:19]
  wire  _GEN_431 = state == 5'ha & cnt[0]; // @[src/main/scala/nulctrl/NulCtrlMP.scala 34:23 388:31]
  wire [3:0] _GEN_432 = state == 5'ha ? _GEN_426 : _GEN_386; // @[src/main/scala/nulctrl/NulCtrlMP.scala 388:31]
  wire [42:0] _GEN_433 = state == 5'ha ? _GEN_429 : _GEN_403; // @[src/main/scala/nulctrl/NulCtrlMP.scala 388:31]
  wire [63:0] _GEN_434 = state == 5'ha ? _GEN_411 : regback_0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26 388:31]
  wire  _GEN_435 = state == 5'ha ? _GEN_425 : _GEN_385; // @[src/main/scala/nulctrl/NulCtrlMP.scala 388:31]
  wire [63:0] _GEN_436 = state == 5'ha ? _GEN_427 : _GEN_387; // @[src/main/scala/nulctrl/NulCtrlMP.scala 388:31]
  wire  _GEN_437 = state == 5'ha ? _GEN_418 : _GEN_401; // @[src/main/scala/nulctrl/NulCtrlMP.scala 388:31]
  wire [31:0] _GEN_438 = state == 5'ha ? _GEN_419 : _GEN_402; // @[src/main/scala/nulctrl/NulCtrlMP.scala 388:31]
  wire  _GEN_439 = state == 5'ha ? _GEN_422 : _GEN_404; // @[src/main/scala/nulctrl/NulCtrlMP.scala 388:31]
  wire [4:0] _GEN_440 = state == 5'ha ? _GEN_430 : _GEN_405; // @[src/main/scala/nulctrl/NulCtrlMP.scala 388:31]
  wire [42:0] _GEN_441 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_433; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_442 = cnt[0] | _GEN_437; // @[src/main/scala/nulctrl/NulCtrlMP.scala 401:22 313:24]
  wire [31:0] _GEN_443 = cnt[0] ? 32'h12000073 : _GEN_438; // @[src/main/scala/nulctrl/NulCtrlMP.scala 401:22 314:28]
  wire [42:0] _GEN_444 = cnt[0] ? _GEN_441 : _GEN_433; // @[src/main/scala/nulctrl/NulCtrlMP.scala 401:22]
  wire [42:0] _GEN_445 = ~io_cpu_0_inst64_busy ? _cnt_T : _GEN_444; // @[src/main/scala/nulctrl/NulCtrlMP.scala 321:36 322:17]
  wire  _GEN_446 = cnt[1] | _GEN_439; // @[src/main/scala/nulctrl/NulCtrlMP.scala 402:22 320:30]
  wire [42:0] _GEN_447 = cnt[1] ? _GEN_445 : _GEN_444; // @[src/main/scala/nulctrl/NulCtrlMP.scala 402:22]
  wire [42:0] _GEN_448 = cnt[2] ? 43'h1 : _GEN_447; // @[src/main/scala/nulctrl/NulCtrlMP.scala 403:22 404:17]
  wire [4:0] _GEN_449 = cnt[2] ? 5'h5 : _GEN_440; // @[src/main/scala/nulctrl/NulCtrlMP.scala 403:22 405:19]
  wire  _GEN_450 = state == 5'hc ? _GEN_442 : _GEN_437; // @[src/main/scala/nulctrl/NulCtrlMP.scala 400:33]
  wire [31:0] _GEN_451 = state == 5'hc ? _GEN_443 : _GEN_438; // @[src/main/scala/nulctrl/NulCtrlMP.scala 400:33]
  wire [42:0] _GEN_452 = state == 5'hc ? _GEN_448 : _GEN_433; // @[src/main/scala/nulctrl/NulCtrlMP.scala 400:33]
  wire  _GEN_453 = state == 5'hc ? _GEN_446 : _GEN_439; // @[src/main/scala/nulctrl/NulCtrlMP.scala 400:33]
  wire [4:0] _GEN_454 = state == 5'hc ? _GEN_449 : _GEN_440; // @[src/main/scala/nulctrl/NulCtrlMP.scala 400:33]
  wire [42:0] _GEN_455 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_452; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_456 = cnt[0] | _GEN_450; // @[src/main/scala/nulctrl/NulCtrlMP.scala 411:22 313:24]
  wire [31:0] _GEN_457 = cnt[0] ? 32'h100f : _GEN_451; // @[src/main/scala/nulctrl/NulCtrlMP.scala 411:22 314:28]
  wire [42:0] _GEN_458 = cnt[0] ? _GEN_455 : _GEN_452; // @[src/main/scala/nulctrl/NulCtrlMP.scala 411:22]
  wire [42:0] _GEN_459 = ~io_cpu_0_inst64_busy ? _cnt_T : _GEN_458; // @[src/main/scala/nulctrl/NulCtrlMP.scala 321:36 322:17]
  wire  _GEN_460 = cnt[1] | _GEN_453; // @[src/main/scala/nulctrl/NulCtrlMP.scala 412:22 320:30]
  wire [42:0] _GEN_461 = cnt[1] ? _GEN_459 : _GEN_458; // @[src/main/scala/nulctrl/NulCtrlMP.scala 412:22]
  wire [42:0] _GEN_462 = cnt[2] ? 43'h1 : _GEN_461; // @[src/main/scala/nulctrl/NulCtrlMP.scala 413:22 414:17]
  wire [4:0] _GEN_463 = cnt[2] ? 5'h5 : _GEN_454; // @[src/main/scala/nulctrl/NulCtrlMP.scala 413:22 415:19]
  wire  _GEN_464 = state == 5'h16 ? _GEN_456 : _GEN_450; // @[src/main/scala/nulctrl/NulCtrlMP.scala 410:33]
  wire [31:0] _GEN_465 = state == 5'h16 ? _GEN_457 : _GEN_451; // @[src/main/scala/nulctrl/NulCtrlMP.scala 410:33]
  wire [42:0] _GEN_466 = state == 5'h16 ? _GEN_462 : _GEN_452; // @[src/main/scala/nulctrl/NulCtrlMP.scala 410:33]
  wire  _GEN_467 = state == 5'h16 ? _GEN_460 : _GEN_453; // @[src/main/scala/nulctrl/NulCtrlMP.scala 410:33]
  wire [4:0] _GEN_468 = state == 5'h16 ? _GEN_463 : _GEN_454; // @[src/main/scala/nulctrl/NulCtrlMP.scala 410:33]
  wire [4:0] _GEN_469 = _T_80 ? 5'h5 : _GEN_468; // @[src/main/scala/nulctrl/NulCtrlMP.scala 422:36 423:19]
  wire [7:0] _GEN_470 = _T_80 ? io_cpu_0_regacc_rdata[7:0] : _GEN_349; // @[src/main/scala/nulctrl/NulCtrlMP.scala 422:36 425:27]
  wire [7:0] _GEN_471 = _T_80 ? io_cpu_0_regacc_rdata[15:8] : _GEN_286; // @[src/main/scala/nulctrl/NulCtrlMP.scala 422:36 425:27]
  wire [7:0] _GEN_472 = _T_80 ? io_cpu_0_regacc_rdata[23:16] : _GEN_287; // @[src/main/scala/nulctrl/NulCtrlMP.scala 422:36 425:27]
  wire [7:0] _GEN_473 = _T_80 ? io_cpu_0_regacc_rdata[31:24] : _GEN_288; // @[src/main/scala/nulctrl/NulCtrlMP.scala 422:36 425:27]
  wire [7:0] _GEN_474 = _T_80 ? io_cpu_0_regacc_rdata[39:32] : _GEN_289; // @[src/main/scala/nulctrl/NulCtrlMP.scala 422:36 425:27]
  wire [7:0] _GEN_475 = _T_80 ? io_cpu_0_regacc_rdata[47:40] : _GEN_290; // @[src/main/scala/nulctrl/NulCtrlMP.scala 422:36 425:27]
  wire [7:0] _GEN_476 = _T_80 ? io_cpu_0_regacc_rdata[55:48] : _GEN_291; // @[src/main/scala/nulctrl/NulCtrlMP.scala 422:36 425:27]
  wire [7:0] _GEN_477 = _T_80 ? io_cpu_0_regacc_rdata[63:56] : _GEN_292; // @[src/main/scala/nulctrl/NulCtrlMP.scala 422:36 425:27]
  wire  _GEN_478 = state == 5'he | _GEN_431; // @[src/main/scala/nulctrl/NulCtrlMP.scala 419:33 420:27]
  wire [4:0] _GEN_479 = state == 5'he ? oparg_2[4:0] : {{1'd0}, _GEN_432}; // @[src/main/scala/nulctrl/NulCtrlMP.scala 419:33 421:28]
  wire [4:0] _GEN_480 = state == 5'he ? _GEN_469 : _GEN_468; // @[src/main/scala/nulctrl/NulCtrlMP.scala 419:33]
  wire [7:0] _GEN_481 = state == 5'he ? _GEN_470 : _GEN_349; // @[src/main/scala/nulctrl/NulCtrlMP.scala 419:33]
  wire [7:0] _GEN_482 = state == 5'he ? _GEN_471 : _GEN_286; // @[src/main/scala/nulctrl/NulCtrlMP.scala 419:33]
  wire [7:0] _GEN_483 = state == 5'he ? _GEN_472 : _GEN_287; // @[src/main/scala/nulctrl/NulCtrlMP.scala 419:33]
  wire [7:0] _GEN_484 = state == 5'he ? _GEN_473 : _GEN_288; // @[src/main/scala/nulctrl/NulCtrlMP.scala 419:33]
  wire [7:0] _GEN_485 = state == 5'he ? _GEN_474 : _GEN_289; // @[src/main/scala/nulctrl/NulCtrlMP.scala 419:33]
  wire [7:0] _GEN_486 = state == 5'he ? _GEN_475 : _GEN_290; // @[src/main/scala/nulctrl/NulCtrlMP.scala 419:33]
  wire [7:0] _GEN_487 = state == 5'he ? _GEN_476 : _GEN_291; // @[src/main/scala/nulctrl/NulCtrlMP.scala 419:33]
  wire [7:0] _GEN_488 = state == 5'he ? _GEN_477 : _GEN_292; // @[src/main/scala/nulctrl/NulCtrlMP.scala 419:33]
  wire [63:0] _io_cpu_0_regacc_wdata_T = {oparg_11,oparg_10,oparg_9,oparg_8,oparg_7,oparg_6,oparg_5,oparg_4}; // @[src/main/scala/nulctrl/NulCtrlMP.scala 438:47]
  wire [4:0] _GEN_489 = _T_80 ? 5'h5 : _GEN_480; // @[src/main/scala/nulctrl/NulCtrlMP.scala 439:36 440:19]
  wire  _GEN_490 = state == 5'hf | _GEN_435; // @[src/main/scala/nulctrl/NulCtrlMP.scala 431:33 432:27]
  wire [4:0] _GEN_491 = state == 5'hf ? oparg_2[4:0] : _GEN_479; // @[src/main/scala/nulctrl/NulCtrlMP.scala 431:33 433:28]
  wire [63:0] _GEN_492 = state == 5'hf ? _io_cpu_0_regacc_wdata_T : _GEN_436; // @[src/main/scala/nulctrl/NulCtrlMP.scala 431:33 438:30]
  wire [4:0] _GEN_493 = state == 5'hf ? _GEN_489 : _GEN_480; // @[src/main/scala/nulctrl/NulCtrlMP.scala 431:33]
  wire [42:0] _GEN_494 = _T_80 ? _cnt_T : _GEN_466; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_495 = _T_80 ? io_cpu_0_regacc_rdata : _GEN_434; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 274:17]
  wire [4:0] _GEN_497 = cnt[0] ? 5'h5 : _GEN_491; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_498 = cnt[0] ? _GEN_494 : _GEN_466; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [63:0] _GEN_499 = cnt[0] ? _GEN_495 : _GEN_434; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [42:0] _GEN_500 = _T_80 ? _cnt_T : _GEN_498; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_501 = _T_80 ? io_cpu_0_regacc_rdata : regback_1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 274:17 265:26]
  wire [4:0] _GEN_503 = cnt[1] ? 5'h6 : _GEN_497; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_504 = cnt[1] ? _GEN_500 : _GEN_498; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [63:0] _GEN_505 = cnt[1] ? _GEN_501 : regback_1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26 327:32]
  wire [42:0] _GEN_506 = _T_80 ? _cnt_T : _GEN_504; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_507 = _T_80 ? io_cpu_0_regacc_rdata : regback_2; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 274:17 265:26]
  wire  _GEN_508 = cnt[2] | (cnt[1] | (cnt[0] | _GEN_478)); // @[src/main/scala/nulctrl/NulCtrlMP.scala 270:27 327:32]
  wire [4:0] _GEN_509 = cnt[2] ? 5'h7 : _GEN_503; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_510 = cnt[2] ? _GEN_506 : _GEN_504; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [63:0] _GEN_511 = cnt[2] ? _GEN_507 : regback_2; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26 327:32]
  wire [42:0] _GEN_512 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_510; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_513 = cnt[3] | _GEN_464; // @[src/main/scala/nulctrl/NulCtrlMP.scala 447:22 313:24]
  wire [31:0] _GEN_514 = cnt[3] ? 32'h342022f3 : _GEN_465; // @[src/main/scala/nulctrl/NulCtrlMP.scala 447:22 314:28]
  wire [42:0] _GEN_515 = cnt[3] ? _GEN_512 : _GEN_510; // @[src/main/scala/nulctrl/NulCtrlMP.scala 447:22]
  wire [42:0] _GEN_516 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_515; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_517 = cnt[4] | _GEN_513; // @[src/main/scala/nulctrl/NulCtrlMP.scala 448:22 313:24]
  wire [31:0] _GEN_518 = cnt[4] ? 32'h34102373 : _GEN_514; // @[src/main/scala/nulctrl/NulCtrlMP.scala 448:22 314:28]
  wire [42:0] _GEN_519 = cnt[4] ? _GEN_516 : _GEN_515; // @[src/main/scala/nulctrl/NulCtrlMP.scala 448:22]
  wire [42:0] _GEN_520 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_519; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_521 = cnt[5] | _GEN_517; // @[src/main/scala/nulctrl/NulCtrlMP.scala 449:22 313:24]
  wire [31:0] _GEN_522 = cnt[5] ? 32'h343023f3 : _GEN_518; // @[src/main/scala/nulctrl/NulCtrlMP.scala 449:22 314:28]
  wire [42:0] _GEN_523 = cnt[5] ? _GEN_520 : _GEN_519; // @[src/main/scala/nulctrl/NulCtrlMP.scala 449:22]
  wire [42:0] _GEN_524 = ~io_cpu_0_inst64_busy ? _cnt_T : _GEN_523; // @[src/main/scala/nulctrl/NulCtrlMP.scala 321:36 322:17]
  wire  _GEN_525 = cnt[6] | _GEN_467; // @[src/main/scala/nulctrl/NulCtrlMP.scala 450:22 320:30]
  wire [42:0] _GEN_526 = cnt[6] ? _GEN_524 : _GEN_523; // @[src/main/scala/nulctrl/NulCtrlMP.scala 450:22]
  wire [42:0] _GEN_527 = _T_80 ? _cnt_T : _GEN_526; // @[src/main/scala/nulctrl/NulCtrlMP.scala 280:36 281:17]
  wire [7:0] _GEN_528 = _T_80 ? io_cpu_0_regacc_rdata[7:0] : _GEN_482; // @[src/main/scala/nulctrl/NulCtrlMP.scala 280:36 283:33]
  wire  _GEN_529 = cnt[7] | _GEN_508; // @[src/main/scala/nulctrl/NulCtrlMP.scala 451:22 278:27]
  wire [4:0] _GEN_530 = cnt[7] ? 5'h5 : _GEN_509; // @[src/main/scala/nulctrl/NulCtrlMP.scala 451:22 279:28]
  wire [42:0] _GEN_531 = cnt[7] ? _GEN_527 : _GEN_526; // @[src/main/scala/nulctrl/NulCtrlMP.scala 451:22]
  wire [7:0] _GEN_532 = cnt[7] ? _GEN_528 : _GEN_482; // @[src/main/scala/nulctrl/NulCtrlMP.scala 451:22]
  wire [42:0] _GEN_533 = _T_80 ? _cnt_T : _GEN_531; // @[src/main/scala/nulctrl/NulCtrlMP.scala 280:36 281:17]
  wire [7:0] _GEN_534 = _T_80 ? io_cpu_0_regacc_rdata[7:0] : _GEN_483; // @[src/main/scala/nulctrl/NulCtrlMP.scala 280:36 283:33]
  wire [7:0] _GEN_535 = _T_80 ? io_cpu_0_regacc_rdata[15:8] : _GEN_484; // @[src/main/scala/nulctrl/NulCtrlMP.scala 280:36 283:33]
  wire [7:0] _GEN_536 = _T_80 ? io_cpu_0_regacc_rdata[23:16] : _GEN_485; // @[src/main/scala/nulctrl/NulCtrlMP.scala 280:36 283:33]
  wire [7:0] _GEN_537 = _T_80 ? io_cpu_0_regacc_rdata[31:24] : _GEN_486; // @[src/main/scala/nulctrl/NulCtrlMP.scala 280:36 283:33]
  wire [7:0] _GEN_538 = _T_80 ? io_cpu_0_regacc_rdata[39:32] : _GEN_487; // @[src/main/scala/nulctrl/NulCtrlMP.scala 280:36 283:33]
  wire [7:0] _GEN_539 = _T_80 ? io_cpu_0_regacc_rdata[47:40] : _GEN_488; // @[src/main/scala/nulctrl/NulCtrlMP.scala 280:36 283:33]
  wire  _GEN_540 = cnt[8] | _GEN_529; // @[src/main/scala/nulctrl/NulCtrlMP.scala 452:22 278:27]
  wire [4:0] _GEN_541 = cnt[8] ? 5'h6 : _GEN_530; // @[src/main/scala/nulctrl/NulCtrlMP.scala 452:22 279:28]
  wire [42:0] _GEN_542 = cnt[8] ? _GEN_533 : _GEN_531; // @[src/main/scala/nulctrl/NulCtrlMP.scala 452:22]
  wire [7:0] _GEN_543 = cnt[8] ? _GEN_534 : _GEN_483; // @[src/main/scala/nulctrl/NulCtrlMP.scala 452:22]
  wire [7:0] _GEN_544 = cnt[8] ? _GEN_535 : _GEN_484; // @[src/main/scala/nulctrl/NulCtrlMP.scala 452:22]
  wire [7:0] _GEN_545 = cnt[8] ? _GEN_536 : _GEN_485; // @[src/main/scala/nulctrl/NulCtrlMP.scala 452:22]
  wire [7:0] _GEN_546 = cnt[8] ? _GEN_537 : _GEN_486; // @[src/main/scala/nulctrl/NulCtrlMP.scala 452:22]
  wire [7:0] _GEN_547 = cnt[8] ? _GEN_538 : _GEN_487; // @[src/main/scala/nulctrl/NulCtrlMP.scala 452:22]
  wire [7:0] _GEN_548 = cnt[8] ? _GEN_539 : _GEN_488; // @[src/main/scala/nulctrl/NulCtrlMP.scala 452:22]
  wire [42:0] _GEN_549 = _T_80 ? _cnt_T : _GEN_542; // @[src/main/scala/nulctrl/NulCtrlMP.scala 280:36 281:17]
  wire  _GEN_556 = cnt[9] | _GEN_540; // @[src/main/scala/nulctrl/NulCtrlMP.scala 453:22 278:27]
  wire [4:0] _GEN_557 = cnt[9] ? 5'h7 : _GEN_541; // @[src/main/scala/nulctrl/NulCtrlMP.scala 453:22 279:28]
  wire [42:0] _GEN_558 = cnt[9] ? _GEN_549 : _GEN_542; // @[src/main/scala/nulctrl/NulCtrlMP.scala 453:22]
  wire [42:0] _GEN_565 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_558; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_567 = cnt[10] ? 5'h5 : _GEN_557; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_568 = cnt[10] ? regback_0 : _GEN_492; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_569 = cnt[10] ? _GEN_565 : _GEN_558; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_570 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_569; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_572 = cnt[11] ? 5'h6 : _GEN_567; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_573 = cnt[11] ? regback_1 : _GEN_568; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_574 = cnt[11] ? _GEN_570 : _GEN_569; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_575 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_574; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire  _GEN_576 = cnt[12] | (cnt[11] | (cnt[10] | _GEN_490)); // @[src/main/scala/nulctrl/NulCtrlMP.scala 288:27 332:32]
  wire [4:0] _GEN_577 = cnt[12] ? 5'h7 : _GEN_572; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_578 = cnt[12] ? regback_2 : _GEN_573; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_579 = cnt[12] ? _GEN_575 : _GEN_574; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_580 = cnt[13] ? 43'h1 : _GEN_579; // @[src/main/scala/nulctrl/NulCtrlMP.scala 455:23 456:17]
  wire [4:0] _GEN_581 = cnt[13] ? 5'h5 : _GEN_493; // @[src/main/scala/nulctrl/NulCtrlMP.scala 455:23 457:19]
  wire  _GEN_582 = state == 5'h9 ? _GEN_556 : _GEN_478; // @[src/main/scala/nulctrl/NulCtrlMP.scala 445:32]
  wire [4:0] _GEN_583 = state == 5'h9 ? _GEN_577 : _GEN_491; // @[src/main/scala/nulctrl/NulCtrlMP.scala 445:32]
  wire [42:0] _GEN_584 = state == 5'h9 ? _GEN_580 : _GEN_466; // @[src/main/scala/nulctrl/NulCtrlMP.scala 445:32]
  wire [63:0] _GEN_585 = state == 5'h9 ? _GEN_499 : _GEN_434; // @[src/main/scala/nulctrl/NulCtrlMP.scala 445:32]
  wire [63:0] _GEN_586 = state == 5'h9 ? _GEN_505 : regback_1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26 445:32]
  wire [63:0] _GEN_587 = state == 5'h9 ? _GEN_511 : regback_2; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26 445:32]
  wire  _GEN_588 = state == 5'h9 ? _GEN_521 : _GEN_464; // @[src/main/scala/nulctrl/NulCtrlMP.scala 445:32]
  wire [31:0] _GEN_589 = state == 5'h9 ? _GEN_522 : _GEN_465; // @[src/main/scala/nulctrl/NulCtrlMP.scala 445:32]
  wire  _GEN_590 = state == 5'h9 ? _GEN_525 : _GEN_467; // @[src/main/scala/nulctrl/NulCtrlMP.scala 445:32]
  wire [7:0] _GEN_591 = state == 5'h9 ? _GEN_532 : _GEN_482; // @[src/main/scala/nulctrl/NulCtrlMP.scala 445:32]
  wire [7:0] _GEN_592 = state == 5'h9 ? _GEN_543 : _GEN_483; // @[src/main/scala/nulctrl/NulCtrlMP.scala 445:32]
  wire [7:0] _GEN_593 = state == 5'h9 ? _GEN_544 : _GEN_484; // @[src/main/scala/nulctrl/NulCtrlMP.scala 445:32]
  wire [7:0] _GEN_594 = state == 5'h9 ? _GEN_545 : _GEN_485; // @[src/main/scala/nulctrl/NulCtrlMP.scala 445:32]
  wire [7:0] _GEN_595 = state == 5'h9 ? _GEN_546 : _GEN_486; // @[src/main/scala/nulctrl/NulCtrlMP.scala 445:32]
  wire [7:0] _GEN_596 = state == 5'h9 ? _GEN_547 : _GEN_487; // @[src/main/scala/nulctrl/NulCtrlMP.scala 445:32]
  wire [7:0] _GEN_597 = state == 5'h9 ? _GEN_548 : _GEN_488; // @[src/main/scala/nulctrl/NulCtrlMP.scala 445:32]
  wire  _GEN_604 = state == 5'h9 ? _GEN_576 : _GEN_490; // @[src/main/scala/nulctrl/NulCtrlMP.scala 445:32]
  wire [63:0] _GEN_605 = state == 5'h9 ? _GEN_578 : _GEN_492; // @[src/main/scala/nulctrl/NulCtrlMP.scala 445:32]
  wire [4:0] _GEN_606 = state == 5'h9 ? _GEN_581 : _GEN_493; // @[src/main/scala/nulctrl/NulCtrlMP.scala 445:32]
  wire [42:0] _GEN_607 = _T_80 ? _cnt_T : _GEN_584; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_608 = _T_80 ? io_cpu_0_regacc_rdata : _GEN_585; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 274:17]
  wire [4:0] _GEN_610 = cnt[0] ? 5'h5 : _GEN_583; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_611 = cnt[0] ? _GEN_607 : _GEN_584; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [63:0] _GEN_612 = cnt[0] ? _GEN_608 : _GEN_585; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [42:0] _GEN_613 = _T_80 ? _cnt_T : _GEN_611; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_614 = _T_80 ? io_cpu_0_regacc_rdata : _GEN_586; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 274:17]
  wire  _GEN_615 = cnt[1] | (cnt[0] | _GEN_582); // @[src/main/scala/nulctrl/NulCtrlMP.scala 270:27 327:32]
  wire [4:0] _GEN_616 = cnt[1] ? 5'h6 : _GEN_610; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_617 = cnt[1] ? _GEN_613 : _GEN_611; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [63:0] _GEN_618 = cnt[1] ? _GEN_614 : _GEN_586; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [63:0] _io_cpu_0_regacc_wdata_T_1 = {16'h0,oparg_7,oparg_6,oparg_5,oparg_4,oparg_3,oparg_2}; // @[src/main/scala/nulctrl/NulCtrlMP.scala 307:47]
  wire [42:0] _GEN_619 = _T_80 ? _cnt_T : _GEN_617; // @[src/main/scala/nulctrl/NulCtrlMP.scala 308:36 309:17]
  wire  _GEN_620 = cnt[2] | _GEN_604; // @[src/main/scala/nulctrl/NulCtrlMP.scala 464:22 296:27]
  wire [4:0] _GEN_621 = cnt[2] ? 5'h6 : _GEN_616; // @[src/main/scala/nulctrl/NulCtrlMP.scala 464:22 297:28]
  wire [63:0] _GEN_622 = cnt[2] ? _io_cpu_0_regacc_wdata_T_1 : _GEN_605; // @[src/main/scala/nulctrl/NulCtrlMP.scala 464:22 307:30]
  wire [42:0] _GEN_623 = cnt[2] ? _GEN_619 : _GEN_617; // @[src/main/scala/nulctrl/NulCtrlMP.scala 464:22]
  wire [42:0] _GEN_624 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_623; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_625 = cnt[3] | _GEN_588; // @[src/main/scala/nulctrl/NulCtrlMP.scala 465:22 313:24]
  wire [31:0] _GEN_626 = cnt[3] ? 32'h34131073 : _GEN_589; // @[src/main/scala/nulctrl/NulCtrlMP.scala 465:22 314:28]
  wire [42:0] _GEN_627 = cnt[3] ? _GEN_624 : _GEN_623; // @[src/main/scala/nulctrl/NulCtrlMP.scala 465:22]
  wire [42:0] _GEN_628 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_627; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_629 = cnt[4] | _GEN_625; // @[src/main/scala/nulctrl/NulCtrlMP.scala 467:22 313:24]
  wire [31:0] _GEN_630 = cnt[4] ? 32'h300293 : _GEN_626; // @[src/main/scala/nulctrl/NulCtrlMP.scala 467:22 314:28]
  wire [42:0] _GEN_631 = cnt[4] ? _GEN_628 : _GEN_627; // @[src/main/scala/nulctrl/NulCtrlMP.scala 467:22]
  wire [42:0] _GEN_632 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_631; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_633 = cnt[5] | _GEN_629; // @[src/main/scala/nulctrl/NulCtrlMP.scala 468:22 313:24]
  wire [31:0] _GEN_634 = cnt[5] ? 32'hb29293 : _GEN_630; // @[src/main/scala/nulctrl/NulCtrlMP.scala 468:22 314:28]
  wire [42:0] _GEN_635 = cnt[5] ? _GEN_632 : _GEN_631; // @[src/main/scala/nulctrl/NulCtrlMP.scala 468:22]
  wire [42:0] _GEN_636 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_635; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_637 = cnt[6] | _GEN_633; // @[src/main/scala/nulctrl/NulCtrlMP.scala 469:22 313:24]
  wire [31:0] _GEN_638 = cnt[6] ? 32'h3002b073 : _GEN_634; // @[src/main/scala/nulctrl/NulCtrlMP.scala 469:22 314:28]
  wire [42:0] _GEN_639 = cnt[6] ? _GEN_636 : _GEN_635; // @[src/main/scala/nulctrl/NulCtrlMP.scala 469:22]
  wire [42:0] _GEN_640 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_639; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_641 = cnt[7] | _GEN_637; // @[src/main/scala/nulctrl/NulCtrlMP.scala 470:22 313:24]
  wire [31:0] _GEN_642 = cnt[7] ? 32'h22b7 : _GEN_638; // @[src/main/scala/nulctrl/NulCtrlMP.scala 470:22 314:28]
  wire [42:0] _GEN_643 = cnt[7] ? _GEN_640 : _GEN_639; // @[src/main/scala/nulctrl/NulCtrlMP.scala 470:22]
  wire [42:0] _GEN_644 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_643; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_645 = cnt[8] | _GEN_641; // @[src/main/scala/nulctrl/NulCtrlMP.scala 477:22 313:24]
  wire [31:0] _GEN_646 = cnt[8] ? 32'h3002a073 : _GEN_642; // @[src/main/scala/nulctrl/NulCtrlMP.scala 477:22 314:28]
  wire [42:0] _GEN_647 = cnt[8] ? _GEN_644 : _GEN_643; // @[src/main/scala/nulctrl/NulCtrlMP.scala 477:22]
  wire [42:0] _GEN_648 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_647; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_649 = cnt[9] | _GEN_645; // @[src/main/scala/nulctrl/NulCtrlMP.scala 484:22 313:24]
  wire [31:0] _GEN_650 = cnt[9] ? 32'h301073 : _GEN_646; // @[src/main/scala/nulctrl/NulCtrlMP.scala 484:22 314:28]
  wire [42:0] _GEN_651 = cnt[9] ? _GEN_648 : _GEN_647; // @[src/main/scala/nulctrl/NulCtrlMP.scala 484:22]
  wire [42:0] _GEN_652 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_651; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_653 = cnt[10] | _GEN_649; // @[src/main/scala/nulctrl/NulCtrlMP.scala 491:23 313:24]
  wire [31:0] _GEN_654 = cnt[10] ? 32'h330000f : _GEN_650; // @[src/main/scala/nulctrl/NulCtrlMP.scala 491:23 314:28]
  wire [42:0] _GEN_655 = cnt[10] ? _GEN_652 : _GEN_651; // @[src/main/scala/nulctrl/NulCtrlMP.scala 491:23]
  wire [42:0] _GEN_656 = ~io_cpu_0_inst64_busy ? _cnt_T : _GEN_655; // @[src/main/scala/nulctrl/NulCtrlMP.scala 321:36 322:17]
  wire  _GEN_657 = cnt[11] | _GEN_590; // @[src/main/scala/nulctrl/NulCtrlMP.scala 492:23 320:30]
  wire [42:0] _GEN_658 = cnt[11] ? _GEN_656 : _GEN_655; // @[src/main/scala/nulctrl/NulCtrlMP.scala 492:23]
  wire [42:0] _GEN_659 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_658; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_661 = cnt[12] ? 5'h5 : _GEN_621; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_662 = cnt[12] ? regback_0 : _GEN_622; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_663 = cnt[12] ? _GEN_659 : _GEN_658; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_664 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_663; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire  _GEN_665 = cnt[13] | (cnt[12] | _GEN_620); // @[src/main/scala/nulctrl/NulCtrlMP.scala 288:27 332:32]
  wire [4:0] _GEN_666 = cnt[13] ? 5'h6 : _GEN_661; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_667 = cnt[13] ? regback_1 : _GEN_662; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_668 = cnt[13] ? _GEN_664 : _GEN_663; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_669 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_668; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_672 = cnt[14] | _GEN_653; // @[src/main/scala/nulctrl/NulCtrlMP.scala 494:23 313:24]
  wire [31:0] _GEN_673 = cnt[14] ? 32'h30200073 : _GEN_654; // @[src/main/scala/nulctrl/NulCtrlMP.scala 494:23 314:28]
  wire [42:0] _GEN_674 = cnt[14] ? _GEN_669 : _GEN_668; // @[src/main/scala/nulctrl/NulCtrlMP.scala 494:23]
  wire  _GEN_676 = cnt[15] | _GEN_657; // @[src/main/scala/nulctrl/NulCtrlMP.scala 501:23 502:34]
  wire [42:0] _GEN_677 = cnt[15] ? _cnt_T : _GEN_674; // @[src/main/scala/nulctrl/NulCtrlMP.scala 501:23 503:17]
  wire [42:0] _GEN_678 = cnt[16] ? 43'h1 : _GEN_677; // @[src/main/scala/nulctrl/NulCtrlMP.scala 505:23 506:17]
  wire [4:0] _GEN_679 = cnt[16] ? 5'h5 : _GEN_606; // @[src/main/scala/nulctrl/NulCtrlMP.scala 505:23 507:19]
  wire  _GEN_680 = state == 5'hb ? _GEN_615 : _GEN_582; // @[src/main/scala/nulctrl/NulCtrlMP.scala 462:33]
  wire [4:0] _GEN_681 = state == 5'hb ? _GEN_666 : _GEN_583; // @[src/main/scala/nulctrl/NulCtrlMP.scala 462:33]
  wire [42:0] _GEN_682 = state == 5'hb ? _GEN_678 : _GEN_584; // @[src/main/scala/nulctrl/NulCtrlMP.scala 462:33]
  wire [63:0] _GEN_683 = state == 5'hb ? _GEN_612 : _GEN_585; // @[src/main/scala/nulctrl/NulCtrlMP.scala 462:33]
  wire [63:0] _GEN_684 = state == 5'hb ? _GEN_618 : _GEN_586; // @[src/main/scala/nulctrl/NulCtrlMP.scala 462:33]
  wire  _GEN_685 = state == 5'hb ? _GEN_665 : _GEN_604; // @[src/main/scala/nulctrl/NulCtrlMP.scala 462:33]
  wire [63:0] _GEN_686 = state == 5'hb ? _GEN_667 : _GEN_605; // @[src/main/scala/nulctrl/NulCtrlMP.scala 462:33]
  wire  _GEN_687 = state == 5'hb ? _GEN_672 : _GEN_588; // @[src/main/scala/nulctrl/NulCtrlMP.scala 462:33]
  wire [31:0] _GEN_688 = state == 5'hb ? _GEN_673 : _GEN_589; // @[src/main/scala/nulctrl/NulCtrlMP.scala 462:33]
  wire  _GEN_689 = state == 5'hb ? _GEN_676 : _GEN_590; // @[src/main/scala/nulctrl/NulCtrlMP.scala 462:33]
  wire [4:0] _GEN_692 = state == 5'hb ? _GEN_679 : _GEN_606; // @[src/main/scala/nulctrl/NulCtrlMP.scala 462:33]
  wire [42:0] _GEN_693 = _T_80 ? _cnt_T : _GEN_682; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_694 = _T_80 ? io_cpu_0_regacc_rdata : _GEN_683; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 274:17]
  wire [4:0] _GEN_696 = cnt[0] ? 5'h5 : _GEN_681; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_697 = cnt[0] ? _GEN_693 : _GEN_682; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [63:0] _GEN_698 = cnt[0] ? _GEN_694 : _GEN_683; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [42:0] _GEN_699 = _T_80 ? _cnt_T : _GEN_697; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_700 = _T_80 ? io_cpu_0_regacc_rdata : _GEN_684; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 274:17]
  wire  _GEN_701 = cnt[1] | (cnt[0] | _GEN_680); // @[src/main/scala/nulctrl/NulCtrlMP.scala 270:27 327:32]
  wire [4:0] _GEN_702 = cnt[1] ? 5'h6 : _GEN_696; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_703 = cnt[1] ? _GEN_699 : _GEN_697; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [63:0] _GEN_704 = cnt[1] ? _GEN_700 : _GEN_684; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [42:0] _GEN_705 = _T_80 ? _cnt_T : _GEN_703; // @[src/main/scala/nulctrl/NulCtrlMP.scala 308:36 309:17]
  wire  _GEN_706 = cnt[2] | _GEN_685; // @[src/main/scala/nulctrl/NulCtrlMP.scala 513:22 296:27]
  wire [4:0] _GEN_707 = cnt[2] ? 5'h5 : _GEN_702; // @[src/main/scala/nulctrl/NulCtrlMP.scala 513:22 297:28]
  wire [63:0] _GEN_708 = cnt[2] ? _io_cpu_0_regacc_wdata_T_1 : _GEN_686; // @[src/main/scala/nulctrl/NulCtrlMP.scala 513:22 307:30]
  wire [42:0] _GEN_709 = cnt[2] ? _GEN_705 : _GEN_703; // @[src/main/scala/nulctrl/NulCtrlMP.scala 513:22]
  wire [42:0] _GEN_710 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_709; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_711 = cnt[3] | _GEN_687; // @[src/main/scala/nulctrl/NulCtrlMP.scala 514:22 313:24]
  wire [31:0] _GEN_712 = cnt[3] ? 32'h2b303 : _GEN_688; // @[src/main/scala/nulctrl/NulCtrlMP.scala 514:22 314:28]
  wire [42:0] _GEN_713 = cnt[3] ? _GEN_710 : _GEN_709; // @[src/main/scala/nulctrl/NulCtrlMP.scala 514:22]
  wire [42:0] _GEN_714 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_713; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_715 = cnt[4] | _GEN_711; // @[src/main/scala/nulctrl/NulCtrlMP.scala 515:22 313:24]
  wire [31:0] _GEN_716 = cnt[4] ? 32'h330000f : _GEN_712; // @[src/main/scala/nulctrl/NulCtrlMP.scala 515:22 314:28]
  wire [42:0] _GEN_717 = cnt[4] ? _GEN_714 : _GEN_713; // @[src/main/scala/nulctrl/NulCtrlMP.scala 515:22]
  wire [42:0] _GEN_718 = ~io_cpu_0_inst64_busy ? _cnt_T : _GEN_717; // @[src/main/scala/nulctrl/NulCtrlMP.scala 321:36 322:17]
  wire  _GEN_719 = cnt[5] | _GEN_689; // @[src/main/scala/nulctrl/NulCtrlMP.scala 516:22 320:30]
  wire [42:0] _GEN_720 = cnt[5] ? _GEN_718 : _GEN_717; // @[src/main/scala/nulctrl/NulCtrlMP.scala 516:22]
  wire [42:0] _GEN_721 = _T_80 ? _cnt_T : _GEN_720; // @[src/main/scala/nulctrl/NulCtrlMP.scala 280:36 281:17]
  wire  _GEN_730 = cnt[6] | _GEN_701; // @[src/main/scala/nulctrl/NulCtrlMP.scala 517:22 278:27]
  wire [4:0] _GEN_731 = cnt[6] ? 5'h6 : _GEN_707; // @[src/main/scala/nulctrl/NulCtrlMP.scala 517:22 279:28]
  wire [42:0] _GEN_732 = cnt[6] ? _GEN_721 : _GEN_720; // @[src/main/scala/nulctrl/NulCtrlMP.scala 517:22]
  wire [42:0] _GEN_741 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_732; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_743 = cnt[7] ? 5'h5 : _GEN_731; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_744 = cnt[7] ? regback_0 : _GEN_708; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_745 = cnt[7] ? _GEN_741 : _GEN_732; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_746 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_745; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire  _GEN_747 = cnt[8] | (cnt[7] | _GEN_706); // @[src/main/scala/nulctrl/NulCtrlMP.scala 288:27 332:32]
  wire [4:0] _GEN_748 = cnt[8] ? 5'h6 : _GEN_743; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_749 = cnt[8] ? regback_1 : _GEN_744; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_750 = cnt[8] ? _GEN_746 : _GEN_745; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_751 = cnt[9] ? 43'h1 : _GEN_750; // @[src/main/scala/nulctrl/NulCtrlMP.scala 519:22 520:17]
  wire [4:0] _GEN_752 = cnt[9] ? 5'h5 : _GEN_692; // @[src/main/scala/nulctrl/NulCtrlMP.scala 519:22 521:19]
  wire  _GEN_753 = state == 5'h10 ? _GEN_730 : _GEN_680; // @[src/main/scala/nulctrl/NulCtrlMP.scala 511:33]
  wire [4:0] _GEN_754 = state == 5'h10 ? _GEN_748 : _GEN_681; // @[src/main/scala/nulctrl/NulCtrlMP.scala 511:33]
  wire [42:0] _GEN_755 = state == 5'h10 ? _GEN_751 : _GEN_682; // @[src/main/scala/nulctrl/NulCtrlMP.scala 511:33]
  wire [63:0] _GEN_756 = state == 5'h10 ? _GEN_698 : _GEN_683; // @[src/main/scala/nulctrl/NulCtrlMP.scala 511:33]
  wire [63:0] _GEN_757 = state == 5'h10 ? _GEN_704 : _GEN_684; // @[src/main/scala/nulctrl/NulCtrlMP.scala 511:33]
  wire  _GEN_758 = state == 5'h10 ? _GEN_747 : _GEN_685; // @[src/main/scala/nulctrl/NulCtrlMP.scala 511:33]
  wire [63:0] _GEN_759 = state == 5'h10 ? _GEN_749 : _GEN_686; // @[src/main/scala/nulctrl/NulCtrlMP.scala 511:33]
  wire  _GEN_760 = state == 5'h10 ? _GEN_715 : _GEN_687; // @[src/main/scala/nulctrl/NulCtrlMP.scala 511:33]
  wire [31:0] _GEN_761 = state == 5'h10 ? _GEN_716 : _GEN_688; // @[src/main/scala/nulctrl/NulCtrlMP.scala 511:33]
  wire  _GEN_762 = state == 5'h10 ? _GEN_719 : _GEN_689; // @[src/main/scala/nulctrl/NulCtrlMP.scala 511:33]
  wire [4:0] _GEN_771 = state == 5'h10 ? _GEN_752 : _GEN_692; // @[src/main/scala/nulctrl/NulCtrlMP.scala 511:33]
  wire [42:0] _GEN_772 = _T_80 ? _cnt_T : _GEN_755; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_773 = _T_80 ? io_cpu_0_regacc_rdata : _GEN_756; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 274:17]
  wire [4:0] _GEN_775 = cnt[0] ? 5'h5 : _GEN_754; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_776 = cnt[0] ? _GEN_772 : _GEN_755; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [63:0] _GEN_777 = cnt[0] ? _GEN_773 : _GEN_756; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [42:0] _GEN_778 = _T_80 ? _cnt_T : _GEN_776; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_779 = _T_80 ? io_cpu_0_regacc_rdata : _GEN_757; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 274:17]
  wire  _GEN_780 = cnt[1] | (cnt[0] | _GEN_753); // @[src/main/scala/nulctrl/NulCtrlMP.scala 270:27 327:32]
  wire [4:0] _GEN_781 = cnt[1] ? 5'h6 : _GEN_775; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_782 = cnt[1] ? _GEN_778 : _GEN_776; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [63:0] _GEN_783 = cnt[1] ? _GEN_779 : _GEN_757; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [42:0] _GEN_784 = _T_80 ? _cnt_T : _GEN_782; // @[src/main/scala/nulctrl/NulCtrlMP.scala 308:36 309:17]
  wire  _GEN_785 = cnt[2] | _GEN_758; // @[src/main/scala/nulctrl/NulCtrlMP.scala 527:22 296:27]
  wire [4:0] _GEN_786 = cnt[2] ? 5'h5 : _GEN_781; // @[src/main/scala/nulctrl/NulCtrlMP.scala 527:22 297:28]
  wire [63:0] _GEN_787 = cnt[2] ? _io_cpu_0_regacc_wdata_T_1 : _GEN_759; // @[src/main/scala/nulctrl/NulCtrlMP.scala 527:22 307:30]
  wire [42:0] _GEN_788 = cnt[2] ? _GEN_784 : _GEN_782; // @[src/main/scala/nulctrl/NulCtrlMP.scala 527:22]
  wire [63:0] _io_cpu_0_regacc_wdata_T_4 = {oparg_15,oparg_14,oparg_13,oparg_12,oparg_11,oparg_10,oparg_9,oparg_8}; // @[src/main/scala/nulctrl/NulCtrlMP.scala 307:47]
  wire [42:0] _GEN_789 = _T_80 ? _cnt_T : _GEN_788; // @[src/main/scala/nulctrl/NulCtrlMP.scala 308:36 309:17]
  wire  _GEN_790 = cnt[3] | _GEN_785; // @[src/main/scala/nulctrl/NulCtrlMP.scala 528:22 296:27]
  wire [4:0] _GEN_791 = cnt[3] ? 5'h6 : _GEN_786; // @[src/main/scala/nulctrl/NulCtrlMP.scala 528:22 297:28]
  wire [63:0] _GEN_792 = cnt[3] ? _io_cpu_0_regacc_wdata_T_4 : _GEN_787; // @[src/main/scala/nulctrl/NulCtrlMP.scala 528:22 307:30]
  wire [42:0] _GEN_793 = cnt[3] ? _GEN_789 : _GEN_788; // @[src/main/scala/nulctrl/NulCtrlMP.scala 528:22]
  wire [42:0] _GEN_794 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_793; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_795 = cnt[4] | _GEN_760; // @[src/main/scala/nulctrl/NulCtrlMP.scala 529:22 313:24]
  wire [31:0] _GEN_796 = cnt[4] ? 32'h62b023 : _GEN_761; // @[src/main/scala/nulctrl/NulCtrlMP.scala 529:22 314:28]
  wire [42:0] _GEN_797 = cnt[4] ? _GEN_794 : _GEN_793; // @[src/main/scala/nulctrl/NulCtrlMP.scala 529:22]
  wire [42:0] _GEN_798 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_797; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_799 = cnt[5] | _GEN_795; // @[src/main/scala/nulctrl/NulCtrlMP.scala 530:22 313:24]
  wire [31:0] _GEN_800 = cnt[5] ? 32'h330000f : _GEN_796; // @[src/main/scala/nulctrl/NulCtrlMP.scala 530:22 314:28]
  wire [42:0] _GEN_801 = cnt[5] ? _GEN_798 : _GEN_797; // @[src/main/scala/nulctrl/NulCtrlMP.scala 530:22]
  wire [42:0] _GEN_802 = ~io_cpu_0_inst64_busy ? _cnt_T : _GEN_801; // @[src/main/scala/nulctrl/NulCtrlMP.scala 321:36 322:17]
  wire  _GEN_803 = cnt[6] | _GEN_762; // @[src/main/scala/nulctrl/NulCtrlMP.scala 531:22 320:30]
  wire [42:0] _GEN_804 = cnt[6] ? _GEN_802 : _GEN_801; // @[src/main/scala/nulctrl/NulCtrlMP.scala 531:22]
  wire [42:0] _GEN_805 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_804; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_807 = cnt[7] ? 5'h5 : _GEN_791; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_808 = cnt[7] ? regback_0 : _GEN_792; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_809 = cnt[7] ? _GEN_805 : _GEN_804; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_810 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_809; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire  _GEN_811 = cnt[8] | (cnt[7] | _GEN_790); // @[src/main/scala/nulctrl/NulCtrlMP.scala 288:27 332:32]
  wire [4:0] _GEN_812 = cnt[8] ? 5'h6 : _GEN_807; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_813 = cnt[8] ? regback_1 : _GEN_808; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_814 = cnt[8] ? _GEN_810 : _GEN_809; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_815 = cnt[9] ? 43'h1 : _GEN_814; // @[src/main/scala/nulctrl/NulCtrlMP.scala 533:22 534:17]
  wire [4:0] _GEN_816 = cnt[9] ? 5'h5 : _GEN_771; // @[src/main/scala/nulctrl/NulCtrlMP.scala 533:22 535:19]
  wire  _GEN_817 = state == 5'h11 ? _GEN_780 : _GEN_753; // @[src/main/scala/nulctrl/NulCtrlMP.scala 525:33]
  wire [4:0] _GEN_818 = state == 5'h11 ? _GEN_812 : _GEN_754; // @[src/main/scala/nulctrl/NulCtrlMP.scala 525:33]
  wire [42:0] _GEN_819 = state == 5'h11 ? _GEN_815 : _GEN_755; // @[src/main/scala/nulctrl/NulCtrlMP.scala 525:33]
  wire [63:0] _GEN_820 = state == 5'h11 ? _GEN_777 : _GEN_756; // @[src/main/scala/nulctrl/NulCtrlMP.scala 525:33]
  wire [63:0] _GEN_821 = state == 5'h11 ? _GEN_783 : _GEN_757; // @[src/main/scala/nulctrl/NulCtrlMP.scala 525:33]
  wire  _GEN_822 = state == 5'h11 ? _GEN_811 : _GEN_758; // @[src/main/scala/nulctrl/NulCtrlMP.scala 525:33]
  wire [63:0] _GEN_823 = state == 5'h11 ? _GEN_813 : _GEN_759; // @[src/main/scala/nulctrl/NulCtrlMP.scala 525:33]
  wire  _GEN_824 = state == 5'h11 ? _GEN_799 : _GEN_760; // @[src/main/scala/nulctrl/NulCtrlMP.scala 525:33]
  wire [31:0] _GEN_825 = state == 5'h11 ? _GEN_800 : _GEN_761; // @[src/main/scala/nulctrl/NulCtrlMP.scala 525:33]
  wire  _GEN_826 = state == 5'h11 ? _GEN_803 : _GEN_762; // @[src/main/scala/nulctrl/NulCtrlMP.scala 525:33]
  wire [4:0] _GEN_827 = state == 5'h11 ? _GEN_816 : _GEN_771; // @[src/main/scala/nulctrl/NulCtrlMP.scala 525:33]
  wire [63:0] pg_base_addr2 = {12'h0,oparg_6,oparg_5,oparg_4,oparg_3,oparg_2,12'h0}; // @[src/main/scala/nulctrl/NulCtrlMP.scala 543:28]
  reg [7:0] pg_loop_cnt; // @[src/main/scala/nulctrl/NulCtrlMP.scala 546:30]
  wire [42:0] _GEN_828 = _T_80 ? _cnt_T : _GEN_819; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_829 = _T_80 ? io_cpu_0_regacc_rdata : _GEN_820; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 274:17]
  wire [4:0] _GEN_831 = cnt[0] ? 5'h5 : _GEN_818; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_832 = cnt[0] ? _GEN_828 : _GEN_819; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [63:0] _GEN_833 = cnt[0] ? _GEN_829 : _GEN_820; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [42:0] _GEN_834 = _T_80 ? _cnt_T : _GEN_832; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_835 = _T_80 ? io_cpu_0_regacc_rdata : _GEN_821; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 274:17]
  wire  _GEN_836 = cnt[1] | (cnt[0] | _GEN_817); // @[src/main/scala/nulctrl/NulCtrlMP.scala 270:27 327:32]
  wire [4:0] _GEN_837 = cnt[1] ? 5'h6 : _GEN_831; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_838 = cnt[1] ? _GEN_834 : _GEN_832; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [63:0] _GEN_839 = cnt[1] ? _GEN_835 : _GEN_821; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [42:0] _GEN_840 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_838; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire  _GEN_841 = cnt[2] | _GEN_822; // @[src/main/scala/nulctrl/NulCtrlMP.scala 551:22 288:27]
  wire [4:0] _GEN_842 = cnt[2] ? 5'h5 : _GEN_837; // @[src/main/scala/nulctrl/NulCtrlMP.scala 551:22 289:28]
  wire [63:0] _GEN_843 = cnt[2] ? pg_base_addr2 : _GEN_823; // @[src/main/scala/nulctrl/NulCtrlMP.scala 551:22 290:30]
  wire [42:0] _GEN_844 = cnt[2] ? _GEN_840 : _GEN_838; // @[src/main/scala/nulctrl/NulCtrlMP.scala 551:22]
  wire [42:0] _GEN_845 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_844; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire  _GEN_846 = cnt[3] | _GEN_841; // @[src/main/scala/nulctrl/NulCtrlMP.scala 552:22 288:27]
  wire [4:0] _GEN_847 = cnt[3] ? 5'h6 : _GEN_842; // @[src/main/scala/nulctrl/NulCtrlMP.scala 552:22 289:28]
  wire [63:0] _GEN_848 = cnt[3] ? 64'h0 : _GEN_843; // @[src/main/scala/nulctrl/NulCtrlMP.scala 552:22 290:30]
  wire [42:0] _GEN_849 = cnt[3] ? _GEN_845 : _GEN_844; // @[src/main/scala/nulctrl/NulCtrlMP.scala 552:22]
  wire [42:0] _GEN_850 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_849; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_851 = cnt[4] | _GEN_824; // @[src/main/scala/nulctrl/NulCtrlMP.scala 553:22 313:24]
  wire [31:0] _GEN_852 = cnt[4] ? 32'h62b023 : _GEN_825; // @[src/main/scala/nulctrl/NulCtrlMP.scala 553:22 314:28]
  wire [42:0] _GEN_853 = cnt[4] ? _GEN_850 : _GEN_849; // @[src/main/scala/nulctrl/NulCtrlMP.scala 553:22]
  wire [42:0] _GEN_854 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_853; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_855 = cnt[5] | _GEN_851; // @[src/main/scala/nulctrl/NulCtrlMP.scala 554:22 313:24]
  wire [31:0] _GEN_856 = cnt[5] ? 32'h62b423 : _GEN_852; // @[src/main/scala/nulctrl/NulCtrlMP.scala 554:22 314:28]
  wire [42:0] _GEN_857 = cnt[5] ? _GEN_854 : _GEN_853; // @[src/main/scala/nulctrl/NulCtrlMP.scala 554:22]
  wire [42:0] _GEN_858 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_857; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_859 = cnt[6] | _GEN_855; // @[src/main/scala/nulctrl/NulCtrlMP.scala 555:22 313:24]
  wire [31:0] _GEN_860 = cnt[6] ? 32'h62b823 : _GEN_856; // @[src/main/scala/nulctrl/NulCtrlMP.scala 555:22 314:28]
  wire [42:0] _GEN_861 = cnt[6] ? _GEN_858 : _GEN_857; // @[src/main/scala/nulctrl/NulCtrlMP.scala 555:22]
  wire [42:0] _GEN_862 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_861; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_863 = cnt[7] | _GEN_859; // @[src/main/scala/nulctrl/NulCtrlMP.scala 556:22 313:24]
  wire [31:0] _GEN_864 = cnt[7] ? 32'h62bc23 : _GEN_860; // @[src/main/scala/nulctrl/NulCtrlMP.scala 556:22 314:28]
  wire [42:0] _GEN_865 = cnt[7] ? _GEN_862 : _GEN_861; // @[src/main/scala/nulctrl/NulCtrlMP.scala 556:22]
  wire [42:0] _GEN_866 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_865; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_867 = cnt[8] | _GEN_863; // @[src/main/scala/nulctrl/NulCtrlMP.scala 557:22 313:24]
  wire [31:0] _GEN_868 = cnt[8] ? 32'h262b023 : _GEN_864; // @[src/main/scala/nulctrl/NulCtrlMP.scala 557:22 314:28]
  wire [42:0] _GEN_869 = cnt[8] ? _GEN_866 : _GEN_865; // @[src/main/scala/nulctrl/NulCtrlMP.scala 557:22]
  wire [42:0] _GEN_870 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_869; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_871 = cnt[9] | _GEN_867; // @[src/main/scala/nulctrl/NulCtrlMP.scala 558:22 313:24]
  wire [31:0] _GEN_872 = cnt[9] ? 32'h262b423 : _GEN_868; // @[src/main/scala/nulctrl/NulCtrlMP.scala 558:22 314:28]
  wire [42:0] _GEN_873 = cnt[9] ? _GEN_870 : _GEN_869; // @[src/main/scala/nulctrl/NulCtrlMP.scala 558:22]
  wire [42:0] _GEN_874 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_873; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_875 = cnt[10] | _GEN_871; // @[src/main/scala/nulctrl/NulCtrlMP.scala 559:23 313:24]
  wire [31:0] _GEN_876 = cnt[10] ? 32'h262b823 : _GEN_872; // @[src/main/scala/nulctrl/NulCtrlMP.scala 559:23 314:28]
  wire [42:0] _GEN_877 = cnt[10] ? _GEN_874 : _GEN_873; // @[src/main/scala/nulctrl/NulCtrlMP.scala 559:23]
  wire [42:0] _GEN_878 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_877; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_879 = cnt[11] | _GEN_875; // @[src/main/scala/nulctrl/NulCtrlMP.scala 560:23 313:24]
  wire [31:0] _GEN_880 = cnt[11] ? 32'h262bc23 : _GEN_876; // @[src/main/scala/nulctrl/NulCtrlMP.scala 560:23 314:28]
  wire [42:0] _GEN_881 = cnt[11] ? _GEN_878 : _GEN_877; // @[src/main/scala/nulctrl/NulCtrlMP.scala 560:23]
  wire [42:0] _GEN_882 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_881; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_883 = cnt[12] | _GEN_879; // @[src/main/scala/nulctrl/NulCtrlMP.scala 561:23 313:24]
  wire [31:0] _GEN_884 = cnt[12] ? 32'h4028293 : _GEN_880; // @[src/main/scala/nulctrl/NulCtrlMP.scala 561:23 314:28]
  wire [42:0] _GEN_885 = cnt[12] ? _GEN_882 : _GEN_881; // @[src/main/scala/nulctrl/NulCtrlMP.scala 561:23]
  wire [42:0] _GEN_886 = ~io_cpu_0_inst64_busy ? _cnt_T : _GEN_885; // @[src/main/scala/nulctrl/NulCtrlMP.scala 321:36 322:17]
  wire  _GEN_887 = cnt[13] | _GEN_826; // @[src/main/scala/nulctrl/NulCtrlMP.scala 562:23 320:30]
  wire [42:0] _GEN_888 = cnt[13] ? _GEN_886 : _GEN_885; // @[src/main/scala/nulctrl/NulCtrlMP.scala 562:23]
  wire [7:0] _pg_loop_cnt_T_1 = pg_loop_cnt + 8'h1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 566:44]
  wire [42:0] _GEN_889 = pg_loop_cnt != 8'h3f ? 43'h10 : _cnt_T; // @[src/main/scala/nulctrl/NulCtrlMP.scala 564:40 565:21 568:21]
  wire [42:0] _GEN_891 = cnt[14] ? _GEN_889 : _GEN_888; // @[src/main/scala/nulctrl/NulCtrlMP.scala 563:23]
  wire [42:0] _GEN_893 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_891; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_894 = cnt[15] | _GEN_883; // @[src/main/scala/nulctrl/NulCtrlMP.scala 572:23 313:24]
  wire [31:0] _GEN_895 = cnt[15] ? 32'h330000f : _GEN_884; // @[src/main/scala/nulctrl/NulCtrlMP.scala 572:23 314:28]
  wire [42:0] _GEN_896 = cnt[15] ? _GEN_893 : _GEN_891; // @[src/main/scala/nulctrl/NulCtrlMP.scala 572:23]
  wire [42:0] _GEN_897 = ~io_cpu_0_inst64_busy ? _cnt_T : _GEN_896; // @[src/main/scala/nulctrl/NulCtrlMP.scala 321:36 322:17]
  wire  _GEN_898 = cnt[16] | _GEN_887; // @[src/main/scala/nulctrl/NulCtrlMP.scala 573:23 320:30]
  wire [42:0] _GEN_899 = cnt[16] ? _GEN_897 : _GEN_896; // @[src/main/scala/nulctrl/NulCtrlMP.scala 573:23]
  wire [42:0] _GEN_900 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_899; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_902 = cnt[17] ? 5'h5 : _GEN_847; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_903 = cnt[17] ? regback_0 : _GEN_848; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_904 = cnt[17] ? _GEN_900 : _GEN_899; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_905 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_904; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire  _GEN_906 = cnt[18] | (cnt[17] | _GEN_846); // @[src/main/scala/nulctrl/NulCtrlMP.scala 288:27 332:32]
  wire [4:0] _GEN_907 = cnt[18] ? 5'h6 : _GEN_902; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_908 = cnt[18] ? regback_1 : _GEN_903; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_909 = cnt[18] ? _GEN_905 : _GEN_904; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_910 = cnt[19] ? 43'h1 : _GEN_909; // @[src/main/scala/nulctrl/NulCtrlMP.scala 575:23 576:17]
  wire [4:0] _GEN_911 = cnt[19] ? 5'h5 : _GEN_827; // @[src/main/scala/nulctrl/NulCtrlMP.scala 575:23 577:19]
  wire  _GEN_912 = state == 5'h13 ? _GEN_836 : _GEN_817; // @[src/main/scala/nulctrl/NulCtrlMP.scala 549:34]
  wire [4:0] _GEN_913 = state == 5'h13 ? _GEN_907 : _GEN_818; // @[src/main/scala/nulctrl/NulCtrlMP.scala 549:34]
  wire [42:0] _GEN_914 = state == 5'h13 ? _GEN_910 : _GEN_819; // @[src/main/scala/nulctrl/NulCtrlMP.scala 549:34]
  wire [63:0] _GEN_915 = state == 5'h13 ? _GEN_833 : _GEN_820; // @[src/main/scala/nulctrl/NulCtrlMP.scala 549:34]
  wire [63:0] _GEN_916 = state == 5'h13 ? _GEN_839 : _GEN_821; // @[src/main/scala/nulctrl/NulCtrlMP.scala 549:34]
  wire  _GEN_917 = state == 5'h13 ? _GEN_906 : _GEN_822; // @[src/main/scala/nulctrl/NulCtrlMP.scala 549:34]
  wire [63:0] _GEN_918 = state == 5'h13 ? _GEN_908 : _GEN_823; // @[src/main/scala/nulctrl/NulCtrlMP.scala 549:34]
  wire  _GEN_919 = state == 5'h13 ? _GEN_894 : _GEN_824; // @[src/main/scala/nulctrl/NulCtrlMP.scala 549:34]
  wire [31:0] _GEN_920 = state == 5'h13 ? _GEN_895 : _GEN_825; // @[src/main/scala/nulctrl/NulCtrlMP.scala 549:34]
  wire  _GEN_921 = state == 5'h13 ? _GEN_898 : _GEN_826; // @[src/main/scala/nulctrl/NulCtrlMP.scala 549:34]
  wire [4:0] _GEN_923 = state == 5'h13 ? _GEN_911 : _GEN_827; // @[src/main/scala/nulctrl/NulCtrlMP.scala 549:34]
  reg [63:0] pgbuf_div8_0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_2; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_3; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_4; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_5; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_6; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_7; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_8; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_9; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_10; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_11; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_12; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_13; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_14; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_15; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_16; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_17; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_18; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_19; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_20; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_21; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_22; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_23; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_24; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_25; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_26; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_27; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_28; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_29; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_30; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_31; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_32; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_33; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_34; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_35; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_36; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_37; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_38; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_39; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_40; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_41; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_42; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_43; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_44; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_45; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_46; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_47; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_48; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_49; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_50; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_51; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_52; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_53; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_54; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_55; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_56; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_57; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_58; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_59; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_60; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_61; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_62; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [63:0] pgbuf_div8_63; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
  reg [11:0] pgbuf_uart_pos; // @[src/main/scala/nulctrl/NulCtrlMP.scala 583:33]
  reg [11:0] pgbuf_cpu_pos; // @[src/main/scala/nulctrl/NulCtrlMP.scala 584:32]
  wire [42:0] _GEN_924 = _T_80 ? _cnt_T : _GEN_914; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_925 = _T_80 ? io_cpu_0_regacc_rdata : _GEN_915; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 274:17]
  wire [4:0] _GEN_927 = cnt[0] ? 5'h5 : _GEN_913; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_928 = cnt[0] ? _GEN_924 : _GEN_914; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [63:0] _GEN_929 = cnt[0] ? _GEN_925 : _GEN_915; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [42:0] _GEN_930 = _T_80 ? _cnt_T : _GEN_928; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_931 = _T_80 ? io_cpu_0_regacc_rdata : _GEN_916; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 274:17]
  wire [4:0] _GEN_933 = cnt[1] ? 5'h6 : _GEN_927; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_934 = cnt[1] ? _GEN_930 : _GEN_928; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [63:0] _GEN_935 = cnt[1] ? _GEN_931 : _GEN_916; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [42:0] _GEN_936 = _T_80 ? _cnt_T : _GEN_934; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_937 = _T_80 ? io_cpu_0_regacc_rdata : _GEN_587; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 274:17]
  wire [4:0] _GEN_939 = cnt[2] ? 5'h7 : _GEN_933; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_940 = cnt[2] ? _GEN_936 : _GEN_934; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [63:0] _GEN_941 = cnt[2] ? _GEN_937 : _GEN_587; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [42:0] _GEN_942 = _T_80 ? _cnt_T : _GEN_940; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_943 = _T_80 ? io_cpu_0_regacc_rdata : regback_3; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 274:17 265:26]
  wire [4:0] _GEN_945 = cnt[3] ? 5'h8 : _GEN_939; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_946 = cnt[3] ? _GEN_942 : _GEN_940; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [63:0] _GEN_947 = cnt[3] ? _GEN_943 : regback_3; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26 327:32]
  wire [42:0] _GEN_948 = _T_80 ? _cnt_T : _GEN_946; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_949 = _T_80 ? io_cpu_0_regacc_rdata : regback_4; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 274:17 265:26]
  wire [4:0] _GEN_951 = cnt[4] ? 5'h9 : _GEN_945; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_952 = cnt[4] ? _GEN_948 : _GEN_946; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [63:0] _GEN_953 = cnt[4] ? _GEN_949 : regback_4; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26 327:32]
  wire [42:0] _GEN_954 = _T_80 ? _cnt_T : _GEN_952; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_955 = _T_80 ? io_cpu_0_regacc_rdata : regback_5; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 274:17 265:26]
  wire [4:0] _GEN_957 = cnt[5] ? 5'ha : _GEN_951; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_958 = cnt[5] ? _GEN_954 : _GEN_952; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [63:0] _GEN_959 = cnt[5] ? _GEN_955 : regback_5; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26 327:32]
  wire [42:0] _GEN_960 = _T_80 ? _cnt_T : _GEN_958; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_961 = _T_80 ? io_cpu_0_regacc_rdata : regback_6; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 274:17 265:26]
  wire [4:0] _GEN_963 = cnt[6] ? 5'hb : _GEN_957; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_964 = cnt[6] ? _GEN_960 : _GEN_958; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [63:0] _GEN_965 = cnt[6] ? _GEN_961 : regback_6; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26 327:32]
  wire [42:0] _GEN_966 = _T_80 ? _cnt_T : _GEN_964; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_967 = _T_80 ? io_cpu_0_regacc_rdata : regback_7; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 274:17 265:26]
  wire [4:0] _GEN_969 = cnt[7] ? 5'hc : _GEN_963; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_970 = cnt[7] ? _GEN_966 : _GEN_964; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [63:0] _GEN_971 = cnt[7] ? _GEN_967 : regback_7; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26 327:32]
  wire [42:0] _GEN_972 = _T_80 ? _cnt_T : _GEN_970; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_973 = _T_80 ? io_cpu_0_regacc_rdata : regback_8; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 274:17 265:26]
  wire  _GEN_974 = cnt[8] | (cnt[7] | (cnt[6] | (cnt[5] | (cnt[4] | (cnt[3] | (cnt[2] | (cnt[1] | (cnt[0] | _GEN_912))))
    )))); // @[src/main/scala/nulctrl/NulCtrlMP.scala 270:27 327:32]
  wire [4:0] _GEN_975 = cnt[8] ? 5'hd : _GEN_969; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_976 = cnt[8] ? _GEN_972 : _GEN_970; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [63:0] _GEN_977 = cnt[8] ? _GEN_973 : regback_8; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26 327:32]
  wire [42:0] _GEN_978 = io_tx_ready ? _cnt_T : _GEN_976; // @[src/main/scala/nulctrl/NulCtrlMP.scala 591:31 592:21]
  wire  _GEN_979 = cnt[9] | _GEN_342; // @[src/main/scala/nulctrl/NulCtrlMP.scala 588:22 589:25]
  wire [7:0] _GEN_980 = cnt[9] ? _io_tx_bits_T : _GEN_343; // @[src/main/scala/nulctrl/NulCtrlMP.scala 588:22 590:24]
  wire [42:0] _GEN_981 = cnt[9] ? _GEN_978 : _GEN_976; // @[src/main/scala/nulctrl/NulCtrlMP.scala 588:22]
  wire [11:0] _T_257 = {opoff, 9'h0}; // @[src/main/scala/nulctrl/NulCtrlMP.scala 595:61]
  wire [63:0] _GEN_3830 = {{52'd0}, _T_257}; // @[src/main/scala/nulctrl/NulCtrlMP.scala 595:52]
  wire [63:0] _T_258 = pg_base_addr2 | _GEN_3830; // @[src/main/scala/nulctrl/NulCtrlMP.scala 595:52]
  wire [42:0] _GEN_982 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_981; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire  _GEN_983 = cnt[10] | _GEN_917; // @[src/main/scala/nulctrl/NulCtrlMP.scala 595:23 288:27]
  wire [4:0] _GEN_984 = cnt[10] ? 5'h5 : _GEN_975; // @[src/main/scala/nulctrl/NulCtrlMP.scala 595:23 289:28]
  wire [63:0] _GEN_985 = cnt[10] ? _T_258 : _GEN_918; // @[src/main/scala/nulctrl/NulCtrlMP.scala 595:23 290:30]
  wire [42:0] _GEN_986 = cnt[10] ? _GEN_982 : _GEN_981; // @[src/main/scala/nulctrl/NulCtrlMP.scala 595:23]
  wire [42:0] _GEN_987 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_986; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_988 = cnt[11] | _GEN_919; // @[src/main/scala/nulctrl/NulCtrlMP.scala 596:23 313:24]
  wire [31:0] _GEN_989 = cnt[11] ? 32'h2b303 : _GEN_920; // @[src/main/scala/nulctrl/NulCtrlMP.scala 596:23 314:28]
  wire [42:0] _GEN_990 = cnt[11] ? _GEN_987 : _GEN_986; // @[src/main/scala/nulctrl/NulCtrlMP.scala 596:23]
  wire [42:0] _GEN_991 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_990; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_992 = cnt[12] | _GEN_988; // @[src/main/scala/nulctrl/NulCtrlMP.scala 597:23 313:24]
  wire [31:0] _GEN_993 = cnt[12] ? 32'h82b383 : _GEN_989; // @[src/main/scala/nulctrl/NulCtrlMP.scala 597:23 314:28]
  wire [42:0] _GEN_994 = cnt[12] ? _GEN_991 : _GEN_990; // @[src/main/scala/nulctrl/NulCtrlMP.scala 597:23]
  wire [42:0] _GEN_995 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_994; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_996 = cnt[13] | _GEN_992; // @[src/main/scala/nulctrl/NulCtrlMP.scala 598:23 313:24]
  wire [31:0] _GEN_997 = cnt[13] ? 32'h102b403 : _GEN_993; // @[src/main/scala/nulctrl/NulCtrlMP.scala 598:23 314:28]
  wire [42:0] _GEN_998 = cnt[13] ? _GEN_995 : _GEN_994; // @[src/main/scala/nulctrl/NulCtrlMP.scala 598:23]
  wire [42:0] _GEN_999 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_998; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_1000 = cnt[14] | _GEN_996; // @[src/main/scala/nulctrl/NulCtrlMP.scala 599:23 313:24]
  wire [31:0] _GEN_1001 = cnt[14] ? 32'h182b483 : _GEN_997; // @[src/main/scala/nulctrl/NulCtrlMP.scala 599:23 314:28]
  wire [42:0] _GEN_1002 = cnt[14] ? _GEN_999 : _GEN_998; // @[src/main/scala/nulctrl/NulCtrlMP.scala 599:23]
  wire [42:0] _GEN_1003 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_1002; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_1004 = cnt[15] | _GEN_1000; // @[src/main/scala/nulctrl/NulCtrlMP.scala 600:23 313:24]
  wire [31:0] _GEN_1005 = cnt[15] ? 32'h202b503 : _GEN_1001; // @[src/main/scala/nulctrl/NulCtrlMP.scala 600:23 314:28]
  wire [42:0] _GEN_1006 = cnt[15] ? _GEN_1003 : _GEN_1002; // @[src/main/scala/nulctrl/NulCtrlMP.scala 600:23]
  wire [42:0] _GEN_1007 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_1006; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_1008 = cnt[16] | _GEN_1004; // @[src/main/scala/nulctrl/NulCtrlMP.scala 601:23 313:24]
  wire [31:0] _GEN_1009 = cnt[16] ? 32'h282b583 : _GEN_1005; // @[src/main/scala/nulctrl/NulCtrlMP.scala 601:23 314:28]
  wire [42:0] _GEN_1010 = cnt[16] ? _GEN_1007 : _GEN_1006; // @[src/main/scala/nulctrl/NulCtrlMP.scala 601:23]
  wire [42:0] _GEN_1011 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_1010; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_1012 = cnt[17] | _GEN_1008; // @[src/main/scala/nulctrl/NulCtrlMP.scala 602:23 313:24]
  wire [31:0] _GEN_1013 = cnt[17] ? 32'h302b603 : _GEN_1009; // @[src/main/scala/nulctrl/NulCtrlMP.scala 602:23 314:28]
  wire [42:0] _GEN_1014 = cnt[17] ? _GEN_1011 : _GEN_1010; // @[src/main/scala/nulctrl/NulCtrlMP.scala 602:23]
  wire [42:0] _GEN_1015 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_1014; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_1016 = cnt[18] | _GEN_1012; // @[src/main/scala/nulctrl/NulCtrlMP.scala 603:23 313:24]
  wire [31:0] _GEN_1017 = cnt[18] ? 32'h382b683 : _GEN_1013; // @[src/main/scala/nulctrl/NulCtrlMP.scala 603:23 314:28]
  wire [42:0] _GEN_1018 = cnt[18] ? _GEN_1015 : _GEN_1014; // @[src/main/scala/nulctrl/NulCtrlMP.scala 603:23]
  wire [42:0] _GEN_1019 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_1018; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_1020 = cnt[19] | _GEN_1016; // @[src/main/scala/nulctrl/NulCtrlMP.scala 604:23 313:24]
  wire [31:0] _GEN_1021 = cnt[19] ? 32'h4028293 : _GEN_1017; // @[src/main/scala/nulctrl/NulCtrlMP.scala 604:23 314:28]
  wire [42:0] _GEN_1022 = cnt[19] ? _GEN_1019 : _GEN_1018; // @[src/main/scala/nulctrl/NulCtrlMP.scala 604:23]
  wire [42:0] _GEN_1023 = ~io_cpu_0_inst64_busy ? _cnt_T : _GEN_1022; // @[src/main/scala/nulctrl/NulCtrlMP.scala 321:36 322:17]
  wire  _GEN_1024 = cnt[20] | _GEN_921; // @[src/main/scala/nulctrl/NulCtrlMP.scala 605:23 320:30]
  wire [42:0] _GEN_1025 = cnt[20] ? _GEN_1023 : _GEN_1022; // @[src/main/scala/nulctrl/NulCtrlMP.scala 605:23]
  wire [9:0] _T_273 = {{1'd0}, pgbuf_cpu_pos[11:3]}; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:77]
  wire [63:0] _GEN_1026 = 6'h0 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1027 = 6'h1 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1028 = 6'h2 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_2; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1029 = 6'h3 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_3; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1030 = 6'h4 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_4; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1031 = 6'h5 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_5; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1032 = 6'h6 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_6; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1033 = 6'h7 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_7; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1034 = 6'h8 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_8; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1035 = 6'h9 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_9; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1036 = 6'ha == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_10; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1037 = 6'hb == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_11; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1038 = 6'hc == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_12; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1039 = 6'hd == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_13; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1040 = 6'he == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_14; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1041 = 6'hf == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_15; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1042 = 6'h10 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_16; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1043 = 6'h11 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_17; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1044 = 6'h12 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_18; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1045 = 6'h13 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_19; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1046 = 6'h14 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_20; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1047 = 6'h15 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_21; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1048 = 6'h16 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_22; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1049 = 6'h17 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_23; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1050 = 6'h18 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_24; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1051 = 6'h19 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_25; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1052 = 6'h1a == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_26; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1053 = 6'h1b == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_27; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1054 = 6'h1c == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_28; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1055 = 6'h1d == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_29; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1056 = 6'h1e == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_30; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1057 = 6'h1f == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_31; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1058 = 6'h20 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_32; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1059 = 6'h21 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_33; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1060 = 6'h22 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_34; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1061 = 6'h23 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_35; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1062 = 6'h24 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_36; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1063 = 6'h25 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_37; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1064 = 6'h26 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_38; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1065 = 6'h27 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_39; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1066 = 6'h28 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_40; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1067 = 6'h29 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_41; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1068 = 6'h2a == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_42; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1069 = 6'h2b == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_43; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1070 = 6'h2c == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_44; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1071 = 6'h2d == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_45; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1072 = 6'h2e == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_46; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1073 = 6'h2f == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_47; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1074 = 6'h30 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_48; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1075 = 6'h31 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_49; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1076 = 6'h32 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_50; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1077 = 6'h33 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_51; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1078 = 6'h34 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_52; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1079 = 6'h35 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_53; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1080 = 6'h36 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_54; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1081 = 6'h37 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_55; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1082 = 6'h38 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_56; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1083 = 6'h39 == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_57; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1084 = 6'h3a == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_58; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1085 = 6'h3b == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_59; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1086 = 6'h3c == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_60; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1087 = 6'h3d == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_61; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1088 = 6'h3e == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_62; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [63:0] _GEN_1089 = 6'h3f == _T_273[5:0] ? io_cpu_0_regacc_rdata : pgbuf_div8_63; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17} 582:29]
  wire [42:0] _GEN_1090 = _T_80 ? _cnt_T : _GEN_1025; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_1091 = _T_80 ? _GEN_1026 : pgbuf_div8_0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1092 = _T_80 ? _GEN_1027 : pgbuf_div8_1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1093 = _T_80 ? _GEN_1028 : pgbuf_div8_2; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1094 = _T_80 ? _GEN_1029 : pgbuf_div8_3; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1095 = _T_80 ? _GEN_1030 : pgbuf_div8_4; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1096 = _T_80 ? _GEN_1031 : pgbuf_div8_5; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1097 = _T_80 ? _GEN_1032 : pgbuf_div8_6; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1098 = _T_80 ? _GEN_1033 : pgbuf_div8_7; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1099 = _T_80 ? _GEN_1034 : pgbuf_div8_8; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1100 = _T_80 ? _GEN_1035 : pgbuf_div8_9; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1101 = _T_80 ? _GEN_1036 : pgbuf_div8_10; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1102 = _T_80 ? _GEN_1037 : pgbuf_div8_11; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1103 = _T_80 ? _GEN_1038 : pgbuf_div8_12; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1104 = _T_80 ? _GEN_1039 : pgbuf_div8_13; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1105 = _T_80 ? _GEN_1040 : pgbuf_div8_14; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1106 = _T_80 ? _GEN_1041 : pgbuf_div8_15; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1107 = _T_80 ? _GEN_1042 : pgbuf_div8_16; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1108 = _T_80 ? _GEN_1043 : pgbuf_div8_17; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1109 = _T_80 ? _GEN_1044 : pgbuf_div8_18; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1110 = _T_80 ? _GEN_1045 : pgbuf_div8_19; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1111 = _T_80 ? _GEN_1046 : pgbuf_div8_20; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1112 = _T_80 ? _GEN_1047 : pgbuf_div8_21; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1113 = _T_80 ? _GEN_1048 : pgbuf_div8_22; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1114 = _T_80 ? _GEN_1049 : pgbuf_div8_23; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1115 = _T_80 ? _GEN_1050 : pgbuf_div8_24; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1116 = _T_80 ? _GEN_1051 : pgbuf_div8_25; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1117 = _T_80 ? _GEN_1052 : pgbuf_div8_26; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1118 = _T_80 ? _GEN_1053 : pgbuf_div8_27; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1119 = _T_80 ? _GEN_1054 : pgbuf_div8_28; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1120 = _T_80 ? _GEN_1055 : pgbuf_div8_29; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1121 = _T_80 ? _GEN_1056 : pgbuf_div8_30; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1122 = _T_80 ? _GEN_1057 : pgbuf_div8_31; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1123 = _T_80 ? _GEN_1058 : pgbuf_div8_32; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1124 = _T_80 ? _GEN_1059 : pgbuf_div8_33; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1125 = _T_80 ? _GEN_1060 : pgbuf_div8_34; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1126 = _T_80 ? _GEN_1061 : pgbuf_div8_35; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1127 = _T_80 ? _GEN_1062 : pgbuf_div8_36; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1128 = _T_80 ? _GEN_1063 : pgbuf_div8_37; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1129 = _T_80 ? _GEN_1064 : pgbuf_div8_38; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1130 = _T_80 ? _GEN_1065 : pgbuf_div8_39; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1131 = _T_80 ? _GEN_1066 : pgbuf_div8_40; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1132 = _T_80 ? _GEN_1067 : pgbuf_div8_41; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1133 = _T_80 ? _GEN_1068 : pgbuf_div8_42; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1134 = _T_80 ? _GEN_1069 : pgbuf_div8_43; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1135 = _T_80 ? _GEN_1070 : pgbuf_div8_44; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1136 = _T_80 ? _GEN_1071 : pgbuf_div8_45; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1137 = _T_80 ? _GEN_1072 : pgbuf_div8_46; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1138 = _T_80 ? _GEN_1073 : pgbuf_div8_47; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1139 = _T_80 ? _GEN_1074 : pgbuf_div8_48; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1140 = _T_80 ? _GEN_1075 : pgbuf_div8_49; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1141 = _T_80 ? _GEN_1076 : pgbuf_div8_50; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1142 = _T_80 ? _GEN_1077 : pgbuf_div8_51; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1143 = _T_80 ? _GEN_1078 : pgbuf_div8_52; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1144 = _T_80 ? _GEN_1079 : pgbuf_div8_53; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1145 = _T_80 ? _GEN_1080 : pgbuf_div8_54; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1146 = _T_80 ? _GEN_1081 : pgbuf_div8_55; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1147 = _T_80 ? _GEN_1082 : pgbuf_div8_56; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1148 = _T_80 ? _GEN_1083 : pgbuf_div8_57; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1149 = _T_80 ? _GEN_1084 : pgbuf_div8_58; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1150 = _T_80 ? _GEN_1085 : pgbuf_div8_59; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1151 = _T_80 ? _GEN_1086 : pgbuf_div8_60; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1152 = _T_80 ? _GEN_1087 : pgbuf_div8_61; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1153 = _T_80 ? _GEN_1088 : pgbuf_div8_62; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [63:0] _GEN_1154 = _T_80 ? _GEN_1089 : pgbuf_div8_63; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 582:29]
  wire [4:0] _GEN_1156 = cnt[21] ? 5'h6 : _GEN_984; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 607:29]
  wire [42:0] _GEN_1157 = cnt[21] ? _GEN_1090 : _GEN_1025; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1158 = cnt[21] ? _GEN_1091 : pgbuf_div8_0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1159 = cnt[21] ? _GEN_1092 : pgbuf_div8_1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1160 = cnt[21] ? _GEN_1093 : pgbuf_div8_2; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1161 = cnt[21] ? _GEN_1094 : pgbuf_div8_3; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1162 = cnt[21] ? _GEN_1095 : pgbuf_div8_4; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1163 = cnt[21] ? _GEN_1096 : pgbuf_div8_5; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1164 = cnt[21] ? _GEN_1097 : pgbuf_div8_6; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1165 = cnt[21] ? _GEN_1098 : pgbuf_div8_7; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1166 = cnt[21] ? _GEN_1099 : pgbuf_div8_8; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1167 = cnt[21] ? _GEN_1100 : pgbuf_div8_9; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1168 = cnt[21] ? _GEN_1101 : pgbuf_div8_10; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1169 = cnt[21] ? _GEN_1102 : pgbuf_div8_11; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1170 = cnt[21] ? _GEN_1103 : pgbuf_div8_12; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1171 = cnt[21] ? _GEN_1104 : pgbuf_div8_13; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1172 = cnt[21] ? _GEN_1105 : pgbuf_div8_14; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1173 = cnt[21] ? _GEN_1106 : pgbuf_div8_15; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1174 = cnt[21] ? _GEN_1107 : pgbuf_div8_16; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1175 = cnt[21] ? _GEN_1108 : pgbuf_div8_17; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1176 = cnt[21] ? _GEN_1109 : pgbuf_div8_18; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1177 = cnt[21] ? _GEN_1110 : pgbuf_div8_19; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1178 = cnt[21] ? _GEN_1111 : pgbuf_div8_20; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1179 = cnt[21] ? _GEN_1112 : pgbuf_div8_21; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1180 = cnt[21] ? _GEN_1113 : pgbuf_div8_22; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1181 = cnt[21] ? _GEN_1114 : pgbuf_div8_23; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1182 = cnt[21] ? _GEN_1115 : pgbuf_div8_24; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1183 = cnt[21] ? _GEN_1116 : pgbuf_div8_25; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1184 = cnt[21] ? _GEN_1117 : pgbuf_div8_26; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1185 = cnt[21] ? _GEN_1118 : pgbuf_div8_27; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1186 = cnt[21] ? _GEN_1119 : pgbuf_div8_28; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1187 = cnt[21] ? _GEN_1120 : pgbuf_div8_29; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1188 = cnt[21] ? _GEN_1121 : pgbuf_div8_30; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1189 = cnt[21] ? _GEN_1122 : pgbuf_div8_31; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1190 = cnt[21] ? _GEN_1123 : pgbuf_div8_32; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1191 = cnt[21] ? _GEN_1124 : pgbuf_div8_33; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1192 = cnt[21] ? _GEN_1125 : pgbuf_div8_34; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1193 = cnt[21] ? _GEN_1126 : pgbuf_div8_35; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1194 = cnt[21] ? _GEN_1127 : pgbuf_div8_36; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1195 = cnt[21] ? _GEN_1128 : pgbuf_div8_37; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1196 = cnt[21] ? _GEN_1129 : pgbuf_div8_38; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1197 = cnt[21] ? _GEN_1130 : pgbuf_div8_39; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1198 = cnt[21] ? _GEN_1131 : pgbuf_div8_40; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1199 = cnt[21] ? _GEN_1132 : pgbuf_div8_41; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1200 = cnt[21] ? _GEN_1133 : pgbuf_div8_42; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1201 = cnt[21] ? _GEN_1134 : pgbuf_div8_43; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1202 = cnt[21] ? _GEN_1135 : pgbuf_div8_44; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1203 = cnt[21] ? _GEN_1136 : pgbuf_div8_45; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1204 = cnt[21] ? _GEN_1137 : pgbuf_div8_46; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1205 = cnt[21] ? _GEN_1138 : pgbuf_div8_47; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1206 = cnt[21] ? _GEN_1139 : pgbuf_div8_48; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1207 = cnt[21] ? _GEN_1140 : pgbuf_div8_49; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1208 = cnt[21] ? _GEN_1141 : pgbuf_div8_50; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1209 = cnt[21] ? _GEN_1142 : pgbuf_div8_51; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1210 = cnt[21] ? _GEN_1143 : pgbuf_div8_52; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1211 = cnt[21] ? _GEN_1144 : pgbuf_div8_53; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1212 = cnt[21] ? _GEN_1145 : pgbuf_div8_54; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1213 = cnt[21] ? _GEN_1146 : pgbuf_div8_55; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1214 = cnt[21] ? _GEN_1147 : pgbuf_div8_56; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1215 = cnt[21] ? _GEN_1148 : pgbuf_div8_57; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1216 = cnt[21] ? _GEN_1149 : pgbuf_div8_58; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1217 = cnt[21] ? _GEN_1150 : pgbuf_div8_59; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1218 = cnt[21] ? _GEN_1151 : pgbuf_div8_60; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1219 = cnt[21] ? _GEN_1152 : pgbuf_div8_61; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1220 = cnt[21] ? _GEN_1153 : pgbuf_div8_62; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [63:0] _GEN_1221 = cnt[21] ? _GEN_1154 : pgbuf_div8_63; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 607:29]
  wire [8:0] _T_280 = pgbuf_cpu_pos[11:3] + 9'h1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:77]
  wire [63:0] _GEN_1222 = 6'h0 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1158; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1223 = 6'h1 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1159; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1224 = 6'h2 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1160; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1225 = 6'h3 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1161; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1226 = 6'h4 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1162; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1227 = 6'h5 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1163; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1228 = 6'h6 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1164; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1229 = 6'h7 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1165; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1230 = 6'h8 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1166; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1231 = 6'h9 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1167; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1232 = 6'ha == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1168; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1233 = 6'hb == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1169; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1234 = 6'hc == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1170; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1235 = 6'hd == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1171; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1236 = 6'he == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1172; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1237 = 6'hf == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1173; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1238 = 6'h10 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1174; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1239 = 6'h11 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1175; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1240 = 6'h12 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1176; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1241 = 6'h13 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1177; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1242 = 6'h14 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1178; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1243 = 6'h15 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1179; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1244 = 6'h16 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1180; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1245 = 6'h17 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1181; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1246 = 6'h18 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1182; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1247 = 6'h19 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1183; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1248 = 6'h1a == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1184; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1249 = 6'h1b == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1185; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1250 = 6'h1c == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1186; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1251 = 6'h1d == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1187; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1252 = 6'h1e == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1188; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1253 = 6'h1f == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1189; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1254 = 6'h20 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1190; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1255 = 6'h21 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1191; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1256 = 6'h22 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1192; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1257 = 6'h23 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1193; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1258 = 6'h24 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1194; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1259 = 6'h25 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1195; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1260 = 6'h26 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1196; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1261 = 6'h27 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1197; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1262 = 6'h28 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1198; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1263 = 6'h29 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1199; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1264 = 6'h2a == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1200; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1265 = 6'h2b == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1201; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1266 = 6'h2c == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1202; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1267 = 6'h2d == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1203; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1268 = 6'h2e == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1204; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1269 = 6'h2f == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1205; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1270 = 6'h30 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1206; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1271 = 6'h31 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1207; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1272 = 6'h32 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1208; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1273 = 6'h33 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1209; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1274 = 6'h34 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1210; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1275 = 6'h35 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1211; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1276 = 6'h36 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1212; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1277 = 6'h37 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1213; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1278 = 6'h38 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1214; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1279 = 6'h39 == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1215; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1280 = 6'h3a == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1216; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1281 = 6'h3b == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1217; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1282 = 6'h3c == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1218; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1283 = 6'h3d == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1219; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1284 = 6'h3e == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1220; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1285 = 6'h3f == _T_280[5:0] ? io_cpu_0_regacc_rdata : _GEN_1221; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [42:0] _GEN_1286 = _T_80 ? _cnt_T : _GEN_1157; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_1287 = _T_80 ? _GEN_1222 : _GEN_1158; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1288 = _T_80 ? _GEN_1223 : _GEN_1159; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1289 = _T_80 ? _GEN_1224 : _GEN_1160; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1290 = _T_80 ? _GEN_1225 : _GEN_1161; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1291 = _T_80 ? _GEN_1226 : _GEN_1162; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1292 = _T_80 ? _GEN_1227 : _GEN_1163; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1293 = _T_80 ? _GEN_1228 : _GEN_1164; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1294 = _T_80 ? _GEN_1229 : _GEN_1165; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1295 = _T_80 ? _GEN_1230 : _GEN_1166; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1296 = _T_80 ? _GEN_1231 : _GEN_1167; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1297 = _T_80 ? _GEN_1232 : _GEN_1168; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1298 = _T_80 ? _GEN_1233 : _GEN_1169; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1299 = _T_80 ? _GEN_1234 : _GEN_1170; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1300 = _T_80 ? _GEN_1235 : _GEN_1171; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1301 = _T_80 ? _GEN_1236 : _GEN_1172; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1302 = _T_80 ? _GEN_1237 : _GEN_1173; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1303 = _T_80 ? _GEN_1238 : _GEN_1174; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1304 = _T_80 ? _GEN_1239 : _GEN_1175; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1305 = _T_80 ? _GEN_1240 : _GEN_1176; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1306 = _T_80 ? _GEN_1241 : _GEN_1177; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1307 = _T_80 ? _GEN_1242 : _GEN_1178; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1308 = _T_80 ? _GEN_1243 : _GEN_1179; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1309 = _T_80 ? _GEN_1244 : _GEN_1180; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1310 = _T_80 ? _GEN_1245 : _GEN_1181; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1311 = _T_80 ? _GEN_1246 : _GEN_1182; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1312 = _T_80 ? _GEN_1247 : _GEN_1183; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1313 = _T_80 ? _GEN_1248 : _GEN_1184; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1314 = _T_80 ? _GEN_1249 : _GEN_1185; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1315 = _T_80 ? _GEN_1250 : _GEN_1186; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1316 = _T_80 ? _GEN_1251 : _GEN_1187; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1317 = _T_80 ? _GEN_1252 : _GEN_1188; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1318 = _T_80 ? _GEN_1253 : _GEN_1189; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1319 = _T_80 ? _GEN_1254 : _GEN_1190; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1320 = _T_80 ? _GEN_1255 : _GEN_1191; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1321 = _T_80 ? _GEN_1256 : _GEN_1192; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1322 = _T_80 ? _GEN_1257 : _GEN_1193; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1323 = _T_80 ? _GEN_1258 : _GEN_1194; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1324 = _T_80 ? _GEN_1259 : _GEN_1195; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1325 = _T_80 ? _GEN_1260 : _GEN_1196; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1326 = _T_80 ? _GEN_1261 : _GEN_1197; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1327 = _T_80 ? _GEN_1262 : _GEN_1198; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1328 = _T_80 ? _GEN_1263 : _GEN_1199; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1329 = _T_80 ? _GEN_1264 : _GEN_1200; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1330 = _T_80 ? _GEN_1265 : _GEN_1201; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1331 = _T_80 ? _GEN_1266 : _GEN_1202; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1332 = _T_80 ? _GEN_1267 : _GEN_1203; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1333 = _T_80 ? _GEN_1268 : _GEN_1204; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1334 = _T_80 ? _GEN_1269 : _GEN_1205; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1335 = _T_80 ? _GEN_1270 : _GEN_1206; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1336 = _T_80 ? _GEN_1271 : _GEN_1207; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1337 = _T_80 ? _GEN_1272 : _GEN_1208; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1338 = _T_80 ? _GEN_1273 : _GEN_1209; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1339 = _T_80 ? _GEN_1274 : _GEN_1210; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1340 = _T_80 ? _GEN_1275 : _GEN_1211; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1341 = _T_80 ? _GEN_1276 : _GEN_1212; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1342 = _T_80 ? _GEN_1277 : _GEN_1213; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1343 = _T_80 ? _GEN_1278 : _GEN_1214; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1344 = _T_80 ? _GEN_1279 : _GEN_1215; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1345 = _T_80 ? _GEN_1280 : _GEN_1216; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1346 = _T_80 ? _GEN_1281 : _GEN_1217; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1347 = _T_80 ? _GEN_1282 : _GEN_1218; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1348 = _T_80 ? _GEN_1283 : _GEN_1219; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1349 = _T_80 ? _GEN_1284 : _GEN_1220; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1350 = _T_80 ? _GEN_1285 : _GEN_1221; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [4:0] _GEN_1352 = cnt[22] ? 5'h7 : _GEN_1156; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 607:29]
  wire [42:0] _GEN_1353 = cnt[22] ? _GEN_1286 : _GEN_1157; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1354 = cnt[22] ? _GEN_1287 : _GEN_1158; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1355 = cnt[22] ? _GEN_1288 : _GEN_1159; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1356 = cnt[22] ? _GEN_1289 : _GEN_1160; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1357 = cnt[22] ? _GEN_1290 : _GEN_1161; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1358 = cnt[22] ? _GEN_1291 : _GEN_1162; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1359 = cnt[22] ? _GEN_1292 : _GEN_1163; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1360 = cnt[22] ? _GEN_1293 : _GEN_1164; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1361 = cnt[22] ? _GEN_1294 : _GEN_1165; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1362 = cnt[22] ? _GEN_1295 : _GEN_1166; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1363 = cnt[22] ? _GEN_1296 : _GEN_1167; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1364 = cnt[22] ? _GEN_1297 : _GEN_1168; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1365 = cnt[22] ? _GEN_1298 : _GEN_1169; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1366 = cnt[22] ? _GEN_1299 : _GEN_1170; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1367 = cnt[22] ? _GEN_1300 : _GEN_1171; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1368 = cnt[22] ? _GEN_1301 : _GEN_1172; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1369 = cnt[22] ? _GEN_1302 : _GEN_1173; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1370 = cnt[22] ? _GEN_1303 : _GEN_1174; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1371 = cnt[22] ? _GEN_1304 : _GEN_1175; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1372 = cnt[22] ? _GEN_1305 : _GEN_1176; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1373 = cnt[22] ? _GEN_1306 : _GEN_1177; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1374 = cnt[22] ? _GEN_1307 : _GEN_1178; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1375 = cnt[22] ? _GEN_1308 : _GEN_1179; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1376 = cnt[22] ? _GEN_1309 : _GEN_1180; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1377 = cnt[22] ? _GEN_1310 : _GEN_1181; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1378 = cnt[22] ? _GEN_1311 : _GEN_1182; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1379 = cnt[22] ? _GEN_1312 : _GEN_1183; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1380 = cnt[22] ? _GEN_1313 : _GEN_1184; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1381 = cnt[22] ? _GEN_1314 : _GEN_1185; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1382 = cnt[22] ? _GEN_1315 : _GEN_1186; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1383 = cnt[22] ? _GEN_1316 : _GEN_1187; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1384 = cnt[22] ? _GEN_1317 : _GEN_1188; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1385 = cnt[22] ? _GEN_1318 : _GEN_1189; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1386 = cnt[22] ? _GEN_1319 : _GEN_1190; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1387 = cnt[22] ? _GEN_1320 : _GEN_1191; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1388 = cnt[22] ? _GEN_1321 : _GEN_1192; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1389 = cnt[22] ? _GEN_1322 : _GEN_1193; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1390 = cnt[22] ? _GEN_1323 : _GEN_1194; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1391 = cnt[22] ? _GEN_1324 : _GEN_1195; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1392 = cnt[22] ? _GEN_1325 : _GEN_1196; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1393 = cnt[22] ? _GEN_1326 : _GEN_1197; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1394 = cnt[22] ? _GEN_1327 : _GEN_1198; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1395 = cnt[22] ? _GEN_1328 : _GEN_1199; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1396 = cnt[22] ? _GEN_1329 : _GEN_1200; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1397 = cnt[22] ? _GEN_1330 : _GEN_1201; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1398 = cnt[22] ? _GEN_1331 : _GEN_1202; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1399 = cnt[22] ? _GEN_1332 : _GEN_1203; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1400 = cnt[22] ? _GEN_1333 : _GEN_1204; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1401 = cnt[22] ? _GEN_1334 : _GEN_1205; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1402 = cnt[22] ? _GEN_1335 : _GEN_1206; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1403 = cnt[22] ? _GEN_1336 : _GEN_1207; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1404 = cnt[22] ? _GEN_1337 : _GEN_1208; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1405 = cnt[22] ? _GEN_1338 : _GEN_1209; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1406 = cnt[22] ? _GEN_1339 : _GEN_1210; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1407 = cnt[22] ? _GEN_1340 : _GEN_1211; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1408 = cnt[22] ? _GEN_1341 : _GEN_1212; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1409 = cnt[22] ? _GEN_1342 : _GEN_1213; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1410 = cnt[22] ? _GEN_1343 : _GEN_1214; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1411 = cnt[22] ? _GEN_1344 : _GEN_1215; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1412 = cnt[22] ? _GEN_1345 : _GEN_1216; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1413 = cnt[22] ? _GEN_1346 : _GEN_1217; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1414 = cnt[22] ? _GEN_1347 : _GEN_1218; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1415 = cnt[22] ? _GEN_1348 : _GEN_1219; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1416 = cnt[22] ? _GEN_1349 : _GEN_1220; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1417 = cnt[22] ? _GEN_1350 : _GEN_1221; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [8:0] _T_286 = pgbuf_cpu_pos[11:3] + 9'h2; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:77]
  wire [63:0] _GEN_1418 = 6'h0 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1354; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1419 = 6'h1 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1355; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1420 = 6'h2 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1356; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1421 = 6'h3 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1357; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1422 = 6'h4 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1358; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1423 = 6'h5 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1359; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1424 = 6'h6 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1360; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1425 = 6'h7 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1361; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1426 = 6'h8 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1362; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1427 = 6'h9 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1363; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1428 = 6'ha == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1364; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1429 = 6'hb == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1365; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1430 = 6'hc == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1366; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1431 = 6'hd == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1367; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1432 = 6'he == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1368; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1433 = 6'hf == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1369; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1434 = 6'h10 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1370; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1435 = 6'h11 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1371; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1436 = 6'h12 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1372; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1437 = 6'h13 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1373; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1438 = 6'h14 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1374; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1439 = 6'h15 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1375; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1440 = 6'h16 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1376; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1441 = 6'h17 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1377; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1442 = 6'h18 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1378; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1443 = 6'h19 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1379; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1444 = 6'h1a == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1380; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1445 = 6'h1b == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1381; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1446 = 6'h1c == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1382; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1447 = 6'h1d == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1383; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1448 = 6'h1e == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1384; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1449 = 6'h1f == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1385; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1450 = 6'h20 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1386; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1451 = 6'h21 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1387; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1452 = 6'h22 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1388; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1453 = 6'h23 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1389; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1454 = 6'h24 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1390; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1455 = 6'h25 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1391; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1456 = 6'h26 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1392; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1457 = 6'h27 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1393; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1458 = 6'h28 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1394; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1459 = 6'h29 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1395; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1460 = 6'h2a == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1396; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1461 = 6'h2b == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1397; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1462 = 6'h2c == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1398; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1463 = 6'h2d == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1399; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1464 = 6'h2e == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1400; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1465 = 6'h2f == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1401; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1466 = 6'h30 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1402; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1467 = 6'h31 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1403; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1468 = 6'h32 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1404; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1469 = 6'h33 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1405; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1470 = 6'h34 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1406; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1471 = 6'h35 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1407; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1472 = 6'h36 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1408; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1473 = 6'h37 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1409; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1474 = 6'h38 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1410; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1475 = 6'h39 == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1411; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1476 = 6'h3a == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1412; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1477 = 6'h3b == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1413; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1478 = 6'h3c == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1414; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1479 = 6'h3d == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1415; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1480 = 6'h3e == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1416; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1481 = 6'h3f == _T_286[5:0] ? io_cpu_0_regacc_rdata : _GEN_1417; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [42:0] _GEN_1482 = _T_80 ? _cnt_T : _GEN_1353; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_1483 = _T_80 ? _GEN_1418 : _GEN_1354; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1484 = _T_80 ? _GEN_1419 : _GEN_1355; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1485 = _T_80 ? _GEN_1420 : _GEN_1356; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1486 = _T_80 ? _GEN_1421 : _GEN_1357; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1487 = _T_80 ? _GEN_1422 : _GEN_1358; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1488 = _T_80 ? _GEN_1423 : _GEN_1359; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1489 = _T_80 ? _GEN_1424 : _GEN_1360; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1490 = _T_80 ? _GEN_1425 : _GEN_1361; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1491 = _T_80 ? _GEN_1426 : _GEN_1362; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1492 = _T_80 ? _GEN_1427 : _GEN_1363; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1493 = _T_80 ? _GEN_1428 : _GEN_1364; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1494 = _T_80 ? _GEN_1429 : _GEN_1365; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1495 = _T_80 ? _GEN_1430 : _GEN_1366; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1496 = _T_80 ? _GEN_1431 : _GEN_1367; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1497 = _T_80 ? _GEN_1432 : _GEN_1368; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1498 = _T_80 ? _GEN_1433 : _GEN_1369; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1499 = _T_80 ? _GEN_1434 : _GEN_1370; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1500 = _T_80 ? _GEN_1435 : _GEN_1371; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1501 = _T_80 ? _GEN_1436 : _GEN_1372; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1502 = _T_80 ? _GEN_1437 : _GEN_1373; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1503 = _T_80 ? _GEN_1438 : _GEN_1374; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1504 = _T_80 ? _GEN_1439 : _GEN_1375; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1505 = _T_80 ? _GEN_1440 : _GEN_1376; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1506 = _T_80 ? _GEN_1441 : _GEN_1377; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1507 = _T_80 ? _GEN_1442 : _GEN_1378; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1508 = _T_80 ? _GEN_1443 : _GEN_1379; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1509 = _T_80 ? _GEN_1444 : _GEN_1380; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1510 = _T_80 ? _GEN_1445 : _GEN_1381; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1511 = _T_80 ? _GEN_1446 : _GEN_1382; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1512 = _T_80 ? _GEN_1447 : _GEN_1383; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1513 = _T_80 ? _GEN_1448 : _GEN_1384; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1514 = _T_80 ? _GEN_1449 : _GEN_1385; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1515 = _T_80 ? _GEN_1450 : _GEN_1386; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1516 = _T_80 ? _GEN_1451 : _GEN_1387; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1517 = _T_80 ? _GEN_1452 : _GEN_1388; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1518 = _T_80 ? _GEN_1453 : _GEN_1389; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1519 = _T_80 ? _GEN_1454 : _GEN_1390; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1520 = _T_80 ? _GEN_1455 : _GEN_1391; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1521 = _T_80 ? _GEN_1456 : _GEN_1392; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1522 = _T_80 ? _GEN_1457 : _GEN_1393; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1523 = _T_80 ? _GEN_1458 : _GEN_1394; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1524 = _T_80 ? _GEN_1459 : _GEN_1395; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1525 = _T_80 ? _GEN_1460 : _GEN_1396; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1526 = _T_80 ? _GEN_1461 : _GEN_1397; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1527 = _T_80 ? _GEN_1462 : _GEN_1398; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1528 = _T_80 ? _GEN_1463 : _GEN_1399; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1529 = _T_80 ? _GEN_1464 : _GEN_1400; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1530 = _T_80 ? _GEN_1465 : _GEN_1401; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1531 = _T_80 ? _GEN_1466 : _GEN_1402; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1532 = _T_80 ? _GEN_1467 : _GEN_1403; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1533 = _T_80 ? _GEN_1468 : _GEN_1404; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1534 = _T_80 ? _GEN_1469 : _GEN_1405; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1535 = _T_80 ? _GEN_1470 : _GEN_1406; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1536 = _T_80 ? _GEN_1471 : _GEN_1407; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1537 = _T_80 ? _GEN_1472 : _GEN_1408; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1538 = _T_80 ? _GEN_1473 : _GEN_1409; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1539 = _T_80 ? _GEN_1474 : _GEN_1410; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1540 = _T_80 ? _GEN_1475 : _GEN_1411; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1541 = _T_80 ? _GEN_1476 : _GEN_1412; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1542 = _T_80 ? _GEN_1477 : _GEN_1413; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1543 = _T_80 ? _GEN_1478 : _GEN_1414; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1544 = _T_80 ? _GEN_1479 : _GEN_1415; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1545 = _T_80 ? _GEN_1480 : _GEN_1416; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1546 = _T_80 ? _GEN_1481 : _GEN_1417; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [4:0] _GEN_1548 = cnt[23] ? 5'h8 : _GEN_1352; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 607:29]
  wire [42:0] _GEN_1549 = cnt[23] ? _GEN_1482 : _GEN_1353; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1550 = cnt[23] ? _GEN_1483 : _GEN_1354; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1551 = cnt[23] ? _GEN_1484 : _GEN_1355; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1552 = cnt[23] ? _GEN_1485 : _GEN_1356; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1553 = cnt[23] ? _GEN_1486 : _GEN_1357; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1554 = cnt[23] ? _GEN_1487 : _GEN_1358; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1555 = cnt[23] ? _GEN_1488 : _GEN_1359; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1556 = cnt[23] ? _GEN_1489 : _GEN_1360; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1557 = cnt[23] ? _GEN_1490 : _GEN_1361; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1558 = cnt[23] ? _GEN_1491 : _GEN_1362; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1559 = cnt[23] ? _GEN_1492 : _GEN_1363; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1560 = cnt[23] ? _GEN_1493 : _GEN_1364; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1561 = cnt[23] ? _GEN_1494 : _GEN_1365; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1562 = cnt[23] ? _GEN_1495 : _GEN_1366; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1563 = cnt[23] ? _GEN_1496 : _GEN_1367; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1564 = cnt[23] ? _GEN_1497 : _GEN_1368; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1565 = cnt[23] ? _GEN_1498 : _GEN_1369; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1566 = cnt[23] ? _GEN_1499 : _GEN_1370; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1567 = cnt[23] ? _GEN_1500 : _GEN_1371; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1568 = cnt[23] ? _GEN_1501 : _GEN_1372; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1569 = cnt[23] ? _GEN_1502 : _GEN_1373; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1570 = cnt[23] ? _GEN_1503 : _GEN_1374; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1571 = cnt[23] ? _GEN_1504 : _GEN_1375; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1572 = cnt[23] ? _GEN_1505 : _GEN_1376; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1573 = cnt[23] ? _GEN_1506 : _GEN_1377; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1574 = cnt[23] ? _GEN_1507 : _GEN_1378; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1575 = cnt[23] ? _GEN_1508 : _GEN_1379; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1576 = cnt[23] ? _GEN_1509 : _GEN_1380; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1577 = cnt[23] ? _GEN_1510 : _GEN_1381; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1578 = cnt[23] ? _GEN_1511 : _GEN_1382; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1579 = cnt[23] ? _GEN_1512 : _GEN_1383; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1580 = cnt[23] ? _GEN_1513 : _GEN_1384; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1581 = cnt[23] ? _GEN_1514 : _GEN_1385; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1582 = cnt[23] ? _GEN_1515 : _GEN_1386; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1583 = cnt[23] ? _GEN_1516 : _GEN_1387; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1584 = cnt[23] ? _GEN_1517 : _GEN_1388; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1585 = cnt[23] ? _GEN_1518 : _GEN_1389; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1586 = cnt[23] ? _GEN_1519 : _GEN_1390; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1587 = cnt[23] ? _GEN_1520 : _GEN_1391; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1588 = cnt[23] ? _GEN_1521 : _GEN_1392; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1589 = cnt[23] ? _GEN_1522 : _GEN_1393; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1590 = cnt[23] ? _GEN_1523 : _GEN_1394; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1591 = cnt[23] ? _GEN_1524 : _GEN_1395; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1592 = cnt[23] ? _GEN_1525 : _GEN_1396; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1593 = cnt[23] ? _GEN_1526 : _GEN_1397; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1594 = cnt[23] ? _GEN_1527 : _GEN_1398; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1595 = cnt[23] ? _GEN_1528 : _GEN_1399; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1596 = cnt[23] ? _GEN_1529 : _GEN_1400; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1597 = cnt[23] ? _GEN_1530 : _GEN_1401; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1598 = cnt[23] ? _GEN_1531 : _GEN_1402; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1599 = cnt[23] ? _GEN_1532 : _GEN_1403; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1600 = cnt[23] ? _GEN_1533 : _GEN_1404; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1601 = cnt[23] ? _GEN_1534 : _GEN_1405; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1602 = cnt[23] ? _GEN_1535 : _GEN_1406; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1603 = cnt[23] ? _GEN_1536 : _GEN_1407; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1604 = cnt[23] ? _GEN_1537 : _GEN_1408; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1605 = cnt[23] ? _GEN_1538 : _GEN_1409; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1606 = cnt[23] ? _GEN_1539 : _GEN_1410; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1607 = cnt[23] ? _GEN_1540 : _GEN_1411; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1608 = cnt[23] ? _GEN_1541 : _GEN_1412; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1609 = cnt[23] ? _GEN_1542 : _GEN_1413; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1610 = cnt[23] ? _GEN_1543 : _GEN_1414; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1611 = cnt[23] ? _GEN_1544 : _GEN_1415; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1612 = cnt[23] ? _GEN_1545 : _GEN_1416; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1613 = cnt[23] ? _GEN_1546 : _GEN_1417; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [8:0] _T_292 = pgbuf_cpu_pos[11:3] + 9'h3; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:77]
  wire [63:0] _GEN_1614 = 6'h0 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1550; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1615 = 6'h1 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1551; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1616 = 6'h2 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1552; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1617 = 6'h3 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1553; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1618 = 6'h4 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1554; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1619 = 6'h5 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1555; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1620 = 6'h6 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1556; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1621 = 6'h7 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1557; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1622 = 6'h8 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1558; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1623 = 6'h9 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1559; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1624 = 6'ha == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1560; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1625 = 6'hb == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1561; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1626 = 6'hc == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1562; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1627 = 6'hd == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1563; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1628 = 6'he == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1564; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1629 = 6'hf == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1565; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1630 = 6'h10 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1566; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1631 = 6'h11 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1567; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1632 = 6'h12 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1568; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1633 = 6'h13 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1569; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1634 = 6'h14 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1570; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1635 = 6'h15 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1571; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1636 = 6'h16 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1572; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1637 = 6'h17 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1573; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1638 = 6'h18 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1574; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1639 = 6'h19 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1575; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1640 = 6'h1a == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1576; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1641 = 6'h1b == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1577; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1642 = 6'h1c == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1578; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1643 = 6'h1d == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1579; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1644 = 6'h1e == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1580; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1645 = 6'h1f == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1581; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1646 = 6'h20 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1582; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1647 = 6'h21 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1583; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1648 = 6'h22 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1584; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1649 = 6'h23 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1585; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1650 = 6'h24 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1586; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1651 = 6'h25 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1587; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1652 = 6'h26 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1588; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1653 = 6'h27 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1589; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1654 = 6'h28 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1590; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1655 = 6'h29 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1591; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1656 = 6'h2a == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1592; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1657 = 6'h2b == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1593; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1658 = 6'h2c == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1594; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1659 = 6'h2d == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1595; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1660 = 6'h2e == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1596; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1661 = 6'h2f == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1597; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1662 = 6'h30 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1598; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1663 = 6'h31 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1599; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1664 = 6'h32 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1600; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1665 = 6'h33 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1601; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1666 = 6'h34 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1602; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1667 = 6'h35 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1603; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1668 = 6'h36 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1604; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1669 = 6'h37 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1605; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1670 = 6'h38 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1606; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1671 = 6'h39 == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1607; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1672 = 6'h3a == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1608; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1673 = 6'h3b == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1609; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1674 = 6'h3c == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1610; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1675 = 6'h3d == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1611; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1676 = 6'h3e == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1612; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1677 = 6'h3f == _T_292[5:0] ? io_cpu_0_regacc_rdata : _GEN_1613; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [42:0] _GEN_1678 = _T_80 ? _cnt_T : _GEN_1549; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_1679 = _T_80 ? _GEN_1614 : _GEN_1550; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1680 = _T_80 ? _GEN_1615 : _GEN_1551; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1681 = _T_80 ? _GEN_1616 : _GEN_1552; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1682 = _T_80 ? _GEN_1617 : _GEN_1553; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1683 = _T_80 ? _GEN_1618 : _GEN_1554; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1684 = _T_80 ? _GEN_1619 : _GEN_1555; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1685 = _T_80 ? _GEN_1620 : _GEN_1556; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1686 = _T_80 ? _GEN_1621 : _GEN_1557; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1687 = _T_80 ? _GEN_1622 : _GEN_1558; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1688 = _T_80 ? _GEN_1623 : _GEN_1559; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1689 = _T_80 ? _GEN_1624 : _GEN_1560; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1690 = _T_80 ? _GEN_1625 : _GEN_1561; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1691 = _T_80 ? _GEN_1626 : _GEN_1562; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1692 = _T_80 ? _GEN_1627 : _GEN_1563; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1693 = _T_80 ? _GEN_1628 : _GEN_1564; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1694 = _T_80 ? _GEN_1629 : _GEN_1565; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1695 = _T_80 ? _GEN_1630 : _GEN_1566; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1696 = _T_80 ? _GEN_1631 : _GEN_1567; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1697 = _T_80 ? _GEN_1632 : _GEN_1568; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1698 = _T_80 ? _GEN_1633 : _GEN_1569; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1699 = _T_80 ? _GEN_1634 : _GEN_1570; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1700 = _T_80 ? _GEN_1635 : _GEN_1571; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1701 = _T_80 ? _GEN_1636 : _GEN_1572; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1702 = _T_80 ? _GEN_1637 : _GEN_1573; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1703 = _T_80 ? _GEN_1638 : _GEN_1574; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1704 = _T_80 ? _GEN_1639 : _GEN_1575; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1705 = _T_80 ? _GEN_1640 : _GEN_1576; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1706 = _T_80 ? _GEN_1641 : _GEN_1577; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1707 = _T_80 ? _GEN_1642 : _GEN_1578; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1708 = _T_80 ? _GEN_1643 : _GEN_1579; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1709 = _T_80 ? _GEN_1644 : _GEN_1580; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1710 = _T_80 ? _GEN_1645 : _GEN_1581; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1711 = _T_80 ? _GEN_1646 : _GEN_1582; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1712 = _T_80 ? _GEN_1647 : _GEN_1583; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1713 = _T_80 ? _GEN_1648 : _GEN_1584; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1714 = _T_80 ? _GEN_1649 : _GEN_1585; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1715 = _T_80 ? _GEN_1650 : _GEN_1586; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1716 = _T_80 ? _GEN_1651 : _GEN_1587; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1717 = _T_80 ? _GEN_1652 : _GEN_1588; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1718 = _T_80 ? _GEN_1653 : _GEN_1589; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1719 = _T_80 ? _GEN_1654 : _GEN_1590; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1720 = _T_80 ? _GEN_1655 : _GEN_1591; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1721 = _T_80 ? _GEN_1656 : _GEN_1592; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1722 = _T_80 ? _GEN_1657 : _GEN_1593; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1723 = _T_80 ? _GEN_1658 : _GEN_1594; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1724 = _T_80 ? _GEN_1659 : _GEN_1595; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1725 = _T_80 ? _GEN_1660 : _GEN_1596; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1726 = _T_80 ? _GEN_1661 : _GEN_1597; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1727 = _T_80 ? _GEN_1662 : _GEN_1598; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1728 = _T_80 ? _GEN_1663 : _GEN_1599; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1729 = _T_80 ? _GEN_1664 : _GEN_1600; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1730 = _T_80 ? _GEN_1665 : _GEN_1601; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1731 = _T_80 ? _GEN_1666 : _GEN_1602; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1732 = _T_80 ? _GEN_1667 : _GEN_1603; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1733 = _T_80 ? _GEN_1668 : _GEN_1604; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1734 = _T_80 ? _GEN_1669 : _GEN_1605; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1735 = _T_80 ? _GEN_1670 : _GEN_1606; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1736 = _T_80 ? _GEN_1671 : _GEN_1607; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1737 = _T_80 ? _GEN_1672 : _GEN_1608; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1738 = _T_80 ? _GEN_1673 : _GEN_1609; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1739 = _T_80 ? _GEN_1674 : _GEN_1610; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1740 = _T_80 ? _GEN_1675 : _GEN_1611; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1741 = _T_80 ? _GEN_1676 : _GEN_1612; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1742 = _T_80 ? _GEN_1677 : _GEN_1613; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [4:0] _GEN_1744 = cnt[24] ? 5'h9 : _GEN_1548; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 607:29]
  wire [42:0] _GEN_1745 = cnt[24] ? _GEN_1678 : _GEN_1549; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1746 = cnt[24] ? _GEN_1679 : _GEN_1550; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1747 = cnt[24] ? _GEN_1680 : _GEN_1551; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1748 = cnt[24] ? _GEN_1681 : _GEN_1552; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1749 = cnt[24] ? _GEN_1682 : _GEN_1553; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1750 = cnt[24] ? _GEN_1683 : _GEN_1554; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1751 = cnt[24] ? _GEN_1684 : _GEN_1555; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1752 = cnt[24] ? _GEN_1685 : _GEN_1556; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1753 = cnt[24] ? _GEN_1686 : _GEN_1557; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1754 = cnt[24] ? _GEN_1687 : _GEN_1558; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1755 = cnt[24] ? _GEN_1688 : _GEN_1559; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1756 = cnt[24] ? _GEN_1689 : _GEN_1560; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1757 = cnt[24] ? _GEN_1690 : _GEN_1561; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1758 = cnt[24] ? _GEN_1691 : _GEN_1562; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1759 = cnt[24] ? _GEN_1692 : _GEN_1563; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1760 = cnt[24] ? _GEN_1693 : _GEN_1564; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1761 = cnt[24] ? _GEN_1694 : _GEN_1565; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1762 = cnt[24] ? _GEN_1695 : _GEN_1566; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1763 = cnt[24] ? _GEN_1696 : _GEN_1567; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1764 = cnt[24] ? _GEN_1697 : _GEN_1568; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1765 = cnt[24] ? _GEN_1698 : _GEN_1569; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1766 = cnt[24] ? _GEN_1699 : _GEN_1570; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1767 = cnt[24] ? _GEN_1700 : _GEN_1571; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1768 = cnt[24] ? _GEN_1701 : _GEN_1572; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1769 = cnt[24] ? _GEN_1702 : _GEN_1573; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1770 = cnt[24] ? _GEN_1703 : _GEN_1574; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1771 = cnt[24] ? _GEN_1704 : _GEN_1575; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1772 = cnt[24] ? _GEN_1705 : _GEN_1576; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1773 = cnt[24] ? _GEN_1706 : _GEN_1577; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1774 = cnt[24] ? _GEN_1707 : _GEN_1578; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1775 = cnt[24] ? _GEN_1708 : _GEN_1579; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1776 = cnt[24] ? _GEN_1709 : _GEN_1580; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1777 = cnt[24] ? _GEN_1710 : _GEN_1581; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1778 = cnt[24] ? _GEN_1711 : _GEN_1582; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1779 = cnt[24] ? _GEN_1712 : _GEN_1583; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1780 = cnt[24] ? _GEN_1713 : _GEN_1584; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1781 = cnt[24] ? _GEN_1714 : _GEN_1585; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1782 = cnt[24] ? _GEN_1715 : _GEN_1586; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1783 = cnt[24] ? _GEN_1716 : _GEN_1587; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1784 = cnt[24] ? _GEN_1717 : _GEN_1588; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1785 = cnt[24] ? _GEN_1718 : _GEN_1589; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1786 = cnt[24] ? _GEN_1719 : _GEN_1590; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1787 = cnt[24] ? _GEN_1720 : _GEN_1591; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1788 = cnt[24] ? _GEN_1721 : _GEN_1592; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1789 = cnt[24] ? _GEN_1722 : _GEN_1593; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1790 = cnt[24] ? _GEN_1723 : _GEN_1594; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1791 = cnt[24] ? _GEN_1724 : _GEN_1595; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1792 = cnt[24] ? _GEN_1725 : _GEN_1596; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1793 = cnt[24] ? _GEN_1726 : _GEN_1597; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1794 = cnt[24] ? _GEN_1727 : _GEN_1598; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1795 = cnt[24] ? _GEN_1728 : _GEN_1599; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1796 = cnt[24] ? _GEN_1729 : _GEN_1600; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1797 = cnt[24] ? _GEN_1730 : _GEN_1601; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1798 = cnt[24] ? _GEN_1731 : _GEN_1602; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1799 = cnt[24] ? _GEN_1732 : _GEN_1603; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1800 = cnt[24] ? _GEN_1733 : _GEN_1604; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1801 = cnt[24] ? _GEN_1734 : _GEN_1605; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1802 = cnt[24] ? _GEN_1735 : _GEN_1606; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1803 = cnt[24] ? _GEN_1736 : _GEN_1607; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1804 = cnt[24] ? _GEN_1737 : _GEN_1608; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1805 = cnt[24] ? _GEN_1738 : _GEN_1609; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1806 = cnt[24] ? _GEN_1739 : _GEN_1610; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1807 = cnt[24] ? _GEN_1740 : _GEN_1611; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1808 = cnt[24] ? _GEN_1741 : _GEN_1612; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1809 = cnt[24] ? _GEN_1742 : _GEN_1613; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [8:0] _T_298 = pgbuf_cpu_pos[11:3] + 9'h4; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:77]
  wire [63:0] _GEN_1810 = 6'h0 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1746; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1811 = 6'h1 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1747; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1812 = 6'h2 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1748; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1813 = 6'h3 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1749; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1814 = 6'h4 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1750; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1815 = 6'h5 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1751; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1816 = 6'h6 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1752; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1817 = 6'h7 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1753; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1818 = 6'h8 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1754; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1819 = 6'h9 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1755; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1820 = 6'ha == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1756; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1821 = 6'hb == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1757; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1822 = 6'hc == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1758; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1823 = 6'hd == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1759; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1824 = 6'he == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1760; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1825 = 6'hf == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1761; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1826 = 6'h10 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1762; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1827 = 6'h11 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1763; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1828 = 6'h12 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1764; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1829 = 6'h13 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1765; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1830 = 6'h14 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1766; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1831 = 6'h15 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1767; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1832 = 6'h16 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1768; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1833 = 6'h17 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1769; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1834 = 6'h18 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1770; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1835 = 6'h19 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1771; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1836 = 6'h1a == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1772; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1837 = 6'h1b == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1773; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1838 = 6'h1c == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1774; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1839 = 6'h1d == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1775; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1840 = 6'h1e == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1776; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1841 = 6'h1f == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1777; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1842 = 6'h20 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1778; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1843 = 6'h21 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1779; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1844 = 6'h22 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1780; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1845 = 6'h23 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1781; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1846 = 6'h24 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1782; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1847 = 6'h25 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1783; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1848 = 6'h26 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1784; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1849 = 6'h27 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1785; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1850 = 6'h28 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1786; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1851 = 6'h29 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1787; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1852 = 6'h2a == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1788; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1853 = 6'h2b == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1789; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1854 = 6'h2c == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1790; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1855 = 6'h2d == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1791; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1856 = 6'h2e == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1792; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1857 = 6'h2f == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1793; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1858 = 6'h30 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1794; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1859 = 6'h31 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1795; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1860 = 6'h32 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1796; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1861 = 6'h33 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1797; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1862 = 6'h34 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1798; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1863 = 6'h35 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1799; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1864 = 6'h36 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1800; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1865 = 6'h37 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1801; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1866 = 6'h38 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1802; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1867 = 6'h39 == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1803; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1868 = 6'h3a == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1804; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1869 = 6'h3b == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1805; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1870 = 6'h3c == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1806; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1871 = 6'h3d == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1807; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1872 = 6'h3e == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1808; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_1873 = 6'h3f == _T_298[5:0] ? io_cpu_0_regacc_rdata : _GEN_1809; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [42:0] _GEN_1874 = _T_80 ? _cnt_T : _GEN_1745; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_1875 = _T_80 ? _GEN_1810 : _GEN_1746; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1876 = _T_80 ? _GEN_1811 : _GEN_1747; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1877 = _T_80 ? _GEN_1812 : _GEN_1748; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1878 = _T_80 ? _GEN_1813 : _GEN_1749; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1879 = _T_80 ? _GEN_1814 : _GEN_1750; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1880 = _T_80 ? _GEN_1815 : _GEN_1751; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1881 = _T_80 ? _GEN_1816 : _GEN_1752; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1882 = _T_80 ? _GEN_1817 : _GEN_1753; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1883 = _T_80 ? _GEN_1818 : _GEN_1754; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1884 = _T_80 ? _GEN_1819 : _GEN_1755; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1885 = _T_80 ? _GEN_1820 : _GEN_1756; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1886 = _T_80 ? _GEN_1821 : _GEN_1757; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1887 = _T_80 ? _GEN_1822 : _GEN_1758; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1888 = _T_80 ? _GEN_1823 : _GEN_1759; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1889 = _T_80 ? _GEN_1824 : _GEN_1760; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1890 = _T_80 ? _GEN_1825 : _GEN_1761; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1891 = _T_80 ? _GEN_1826 : _GEN_1762; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1892 = _T_80 ? _GEN_1827 : _GEN_1763; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1893 = _T_80 ? _GEN_1828 : _GEN_1764; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1894 = _T_80 ? _GEN_1829 : _GEN_1765; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1895 = _T_80 ? _GEN_1830 : _GEN_1766; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1896 = _T_80 ? _GEN_1831 : _GEN_1767; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1897 = _T_80 ? _GEN_1832 : _GEN_1768; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1898 = _T_80 ? _GEN_1833 : _GEN_1769; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1899 = _T_80 ? _GEN_1834 : _GEN_1770; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1900 = _T_80 ? _GEN_1835 : _GEN_1771; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1901 = _T_80 ? _GEN_1836 : _GEN_1772; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1902 = _T_80 ? _GEN_1837 : _GEN_1773; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1903 = _T_80 ? _GEN_1838 : _GEN_1774; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1904 = _T_80 ? _GEN_1839 : _GEN_1775; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1905 = _T_80 ? _GEN_1840 : _GEN_1776; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1906 = _T_80 ? _GEN_1841 : _GEN_1777; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1907 = _T_80 ? _GEN_1842 : _GEN_1778; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1908 = _T_80 ? _GEN_1843 : _GEN_1779; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1909 = _T_80 ? _GEN_1844 : _GEN_1780; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1910 = _T_80 ? _GEN_1845 : _GEN_1781; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1911 = _T_80 ? _GEN_1846 : _GEN_1782; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1912 = _T_80 ? _GEN_1847 : _GEN_1783; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1913 = _T_80 ? _GEN_1848 : _GEN_1784; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1914 = _T_80 ? _GEN_1849 : _GEN_1785; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1915 = _T_80 ? _GEN_1850 : _GEN_1786; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1916 = _T_80 ? _GEN_1851 : _GEN_1787; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1917 = _T_80 ? _GEN_1852 : _GEN_1788; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1918 = _T_80 ? _GEN_1853 : _GEN_1789; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1919 = _T_80 ? _GEN_1854 : _GEN_1790; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1920 = _T_80 ? _GEN_1855 : _GEN_1791; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1921 = _T_80 ? _GEN_1856 : _GEN_1792; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1922 = _T_80 ? _GEN_1857 : _GEN_1793; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1923 = _T_80 ? _GEN_1858 : _GEN_1794; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1924 = _T_80 ? _GEN_1859 : _GEN_1795; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1925 = _T_80 ? _GEN_1860 : _GEN_1796; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1926 = _T_80 ? _GEN_1861 : _GEN_1797; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1927 = _T_80 ? _GEN_1862 : _GEN_1798; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1928 = _T_80 ? _GEN_1863 : _GEN_1799; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1929 = _T_80 ? _GEN_1864 : _GEN_1800; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1930 = _T_80 ? _GEN_1865 : _GEN_1801; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1931 = _T_80 ? _GEN_1866 : _GEN_1802; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1932 = _T_80 ? _GEN_1867 : _GEN_1803; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1933 = _T_80 ? _GEN_1868 : _GEN_1804; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1934 = _T_80 ? _GEN_1869 : _GEN_1805; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1935 = _T_80 ? _GEN_1870 : _GEN_1806; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1936 = _T_80 ? _GEN_1871 : _GEN_1807; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1937 = _T_80 ? _GEN_1872 : _GEN_1808; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_1938 = _T_80 ? _GEN_1873 : _GEN_1809; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [4:0] _GEN_1940 = cnt[25] ? 5'ha : _GEN_1744; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 607:29]
  wire [42:0] _GEN_1941 = cnt[25] ? _GEN_1874 : _GEN_1745; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1942 = cnt[25] ? _GEN_1875 : _GEN_1746; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1943 = cnt[25] ? _GEN_1876 : _GEN_1747; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1944 = cnt[25] ? _GEN_1877 : _GEN_1748; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1945 = cnt[25] ? _GEN_1878 : _GEN_1749; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1946 = cnt[25] ? _GEN_1879 : _GEN_1750; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1947 = cnt[25] ? _GEN_1880 : _GEN_1751; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1948 = cnt[25] ? _GEN_1881 : _GEN_1752; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1949 = cnt[25] ? _GEN_1882 : _GEN_1753; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1950 = cnt[25] ? _GEN_1883 : _GEN_1754; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1951 = cnt[25] ? _GEN_1884 : _GEN_1755; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1952 = cnt[25] ? _GEN_1885 : _GEN_1756; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1953 = cnt[25] ? _GEN_1886 : _GEN_1757; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1954 = cnt[25] ? _GEN_1887 : _GEN_1758; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1955 = cnt[25] ? _GEN_1888 : _GEN_1759; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1956 = cnt[25] ? _GEN_1889 : _GEN_1760; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1957 = cnt[25] ? _GEN_1890 : _GEN_1761; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1958 = cnt[25] ? _GEN_1891 : _GEN_1762; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1959 = cnt[25] ? _GEN_1892 : _GEN_1763; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1960 = cnt[25] ? _GEN_1893 : _GEN_1764; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1961 = cnt[25] ? _GEN_1894 : _GEN_1765; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1962 = cnt[25] ? _GEN_1895 : _GEN_1766; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1963 = cnt[25] ? _GEN_1896 : _GEN_1767; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1964 = cnt[25] ? _GEN_1897 : _GEN_1768; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1965 = cnt[25] ? _GEN_1898 : _GEN_1769; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1966 = cnt[25] ? _GEN_1899 : _GEN_1770; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1967 = cnt[25] ? _GEN_1900 : _GEN_1771; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1968 = cnt[25] ? _GEN_1901 : _GEN_1772; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1969 = cnt[25] ? _GEN_1902 : _GEN_1773; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1970 = cnt[25] ? _GEN_1903 : _GEN_1774; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1971 = cnt[25] ? _GEN_1904 : _GEN_1775; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1972 = cnt[25] ? _GEN_1905 : _GEN_1776; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1973 = cnt[25] ? _GEN_1906 : _GEN_1777; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1974 = cnt[25] ? _GEN_1907 : _GEN_1778; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1975 = cnt[25] ? _GEN_1908 : _GEN_1779; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1976 = cnt[25] ? _GEN_1909 : _GEN_1780; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1977 = cnt[25] ? _GEN_1910 : _GEN_1781; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1978 = cnt[25] ? _GEN_1911 : _GEN_1782; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1979 = cnt[25] ? _GEN_1912 : _GEN_1783; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1980 = cnt[25] ? _GEN_1913 : _GEN_1784; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1981 = cnt[25] ? _GEN_1914 : _GEN_1785; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1982 = cnt[25] ? _GEN_1915 : _GEN_1786; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1983 = cnt[25] ? _GEN_1916 : _GEN_1787; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1984 = cnt[25] ? _GEN_1917 : _GEN_1788; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1985 = cnt[25] ? _GEN_1918 : _GEN_1789; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1986 = cnt[25] ? _GEN_1919 : _GEN_1790; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1987 = cnt[25] ? _GEN_1920 : _GEN_1791; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1988 = cnt[25] ? _GEN_1921 : _GEN_1792; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1989 = cnt[25] ? _GEN_1922 : _GEN_1793; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1990 = cnt[25] ? _GEN_1923 : _GEN_1794; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1991 = cnt[25] ? _GEN_1924 : _GEN_1795; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1992 = cnt[25] ? _GEN_1925 : _GEN_1796; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1993 = cnt[25] ? _GEN_1926 : _GEN_1797; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1994 = cnt[25] ? _GEN_1927 : _GEN_1798; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1995 = cnt[25] ? _GEN_1928 : _GEN_1799; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1996 = cnt[25] ? _GEN_1929 : _GEN_1800; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1997 = cnt[25] ? _GEN_1930 : _GEN_1801; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1998 = cnt[25] ? _GEN_1931 : _GEN_1802; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_1999 = cnt[25] ? _GEN_1932 : _GEN_1803; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2000 = cnt[25] ? _GEN_1933 : _GEN_1804; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2001 = cnt[25] ? _GEN_1934 : _GEN_1805; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2002 = cnt[25] ? _GEN_1935 : _GEN_1806; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2003 = cnt[25] ? _GEN_1936 : _GEN_1807; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2004 = cnt[25] ? _GEN_1937 : _GEN_1808; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2005 = cnt[25] ? _GEN_1938 : _GEN_1809; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [8:0] _T_304 = pgbuf_cpu_pos[11:3] + 9'h5; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:77]
  wire [63:0] _GEN_2006 = 6'h0 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1942; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2007 = 6'h1 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1943; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2008 = 6'h2 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1944; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2009 = 6'h3 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1945; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2010 = 6'h4 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1946; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2011 = 6'h5 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1947; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2012 = 6'h6 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1948; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2013 = 6'h7 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1949; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2014 = 6'h8 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1950; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2015 = 6'h9 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1951; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2016 = 6'ha == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1952; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2017 = 6'hb == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1953; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2018 = 6'hc == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1954; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2019 = 6'hd == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1955; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2020 = 6'he == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1956; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2021 = 6'hf == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1957; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2022 = 6'h10 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1958; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2023 = 6'h11 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1959; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2024 = 6'h12 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1960; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2025 = 6'h13 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1961; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2026 = 6'h14 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1962; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2027 = 6'h15 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1963; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2028 = 6'h16 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1964; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2029 = 6'h17 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1965; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2030 = 6'h18 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1966; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2031 = 6'h19 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1967; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2032 = 6'h1a == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1968; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2033 = 6'h1b == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1969; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2034 = 6'h1c == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1970; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2035 = 6'h1d == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1971; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2036 = 6'h1e == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1972; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2037 = 6'h1f == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1973; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2038 = 6'h20 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1974; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2039 = 6'h21 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1975; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2040 = 6'h22 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1976; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2041 = 6'h23 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1977; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2042 = 6'h24 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1978; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2043 = 6'h25 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1979; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2044 = 6'h26 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1980; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2045 = 6'h27 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1981; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2046 = 6'h28 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1982; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2047 = 6'h29 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1983; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2048 = 6'h2a == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1984; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2049 = 6'h2b == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1985; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2050 = 6'h2c == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1986; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2051 = 6'h2d == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1987; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2052 = 6'h2e == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1988; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2053 = 6'h2f == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1989; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2054 = 6'h30 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1990; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2055 = 6'h31 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1991; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2056 = 6'h32 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1992; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2057 = 6'h33 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1993; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2058 = 6'h34 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1994; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2059 = 6'h35 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1995; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2060 = 6'h36 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1996; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2061 = 6'h37 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1997; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2062 = 6'h38 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1998; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2063 = 6'h39 == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_1999; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2064 = 6'h3a == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_2000; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2065 = 6'h3b == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_2001; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2066 = 6'h3c == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_2002; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2067 = 6'h3d == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_2003; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2068 = 6'h3e == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_2004; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2069 = 6'h3f == _T_304[5:0] ? io_cpu_0_regacc_rdata : _GEN_2005; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [42:0] _GEN_2070 = _T_80 ? _cnt_T : _GEN_1941; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_2071 = _T_80 ? _GEN_2006 : _GEN_1942; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2072 = _T_80 ? _GEN_2007 : _GEN_1943; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2073 = _T_80 ? _GEN_2008 : _GEN_1944; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2074 = _T_80 ? _GEN_2009 : _GEN_1945; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2075 = _T_80 ? _GEN_2010 : _GEN_1946; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2076 = _T_80 ? _GEN_2011 : _GEN_1947; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2077 = _T_80 ? _GEN_2012 : _GEN_1948; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2078 = _T_80 ? _GEN_2013 : _GEN_1949; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2079 = _T_80 ? _GEN_2014 : _GEN_1950; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2080 = _T_80 ? _GEN_2015 : _GEN_1951; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2081 = _T_80 ? _GEN_2016 : _GEN_1952; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2082 = _T_80 ? _GEN_2017 : _GEN_1953; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2083 = _T_80 ? _GEN_2018 : _GEN_1954; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2084 = _T_80 ? _GEN_2019 : _GEN_1955; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2085 = _T_80 ? _GEN_2020 : _GEN_1956; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2086 = _T_80 ? _GEN_2021 : _GEN_1957; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2087 = _T_80 ? _GEN_2022 : _GEN_1958; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2088 = _T_80 ? _GEN_2023 : _GEN_1959; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2089 = _T_80 ? _GEN_2024 : _GEN_1960; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2090 = _T_80 ? _GEN_2025 : _GEN_1961; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2091 = _T_80 ? _GEN_2026 : _GEN_1962; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2092 = _T_80 ? _GEN_2027 : _GEN_1963; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2093 = _T_80 ? _GEN_2028 : _GEN_1964; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2094 = _T_80 ? _GEN_2029 : _GEN_1965; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2095 = _T_80 ? _GEN_2030 : _GEN_1966; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2096 = _T_80 ? _GEN_2031 : _GEN_1967; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2097 = _T_80 ? _GEN_2032 : _GEN_1968; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2098 = _T_80 ? _GEN_2033 : _GEN_1969; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2099 = _T_80 ? _GEN_2034 : _GEN_1970; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2100 = _T_80 ? _GEN_2035 : _GEN_1971; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2101 = _T_80 ? _GEN_2036 : _GEN_1972; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2102 = _T_80 ? _GEN_2037 : _GEN_1973; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2103 = _T_80 ? _GEN_2038 : _GEN_1974; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2104 = _T_80 ? _GEN_2039 : _GEN_1975; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2105 = _T_80 ? _GEN_2040 : _GEN_1976; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2106 = _T_80 ? _GEN_2041 : _GEN_1977; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2107 = _T_80 ? _GEN_2042 : _GEN_1978; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2108 = _T_80 ? _GEN_2043 : _GEN_1979; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2109 = _T_80 ? _GEN_2044 : _GEN_1980; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2110 = _T_80 ? _GEN_2045 : _GEN_1981; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2111 = _T_80 ? _GEN_2046 : _GEN_1982; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2112 = _T_80 ? _GEN_2047 : _GEN_1983; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2113 = _T_80 ? _GEN_2048 : _GEN_1984; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2114 = _T_80 ? _GEN_2049 : _GEN_1985; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2115 = _T_80 ? _GEN_2050 : _GEN_1986; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2116 = _T_80 ? _GEN_2051 : _GEN_1987; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2117 = _T_80 ? _GEN_2052 : _GEN_1988; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2118 = _T_80 ? _GEN_2053 : _GEN_1989; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2119 = _T_80 ? _GEN_2054 : _GEN_1990; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2120 = _T_80 ? _GEN_2055 : _GEN_1991; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2121 = _T_80 ? _GEN_2056 : _GEN_1992; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2122 = _T_80 ? _GEN_2057 : _GEN_1993; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2123 = _T_80 ? _GEN_2058 : _GEN_1994; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2124 = _T_80 ? _GEN_2059 : _GEN_1995; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2125 = _T_80 ? _GEN_2060 : _GEN_1996; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2126 = _T_80 ? _GEN_2061 : _GEN_1997; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2127 = _T_80 ? _GEN_2062 : _GEN_1998; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2128 = _T_80 ? _GEN_2063 : _GEN_1999; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2129 = _T_80 ? _GEN_2064 : _GEN_2000; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2130 = _T_80 ? _GEN_2065 : _GEN_2001; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2131 = _T_80 ? _GEN_2066 : _GEN_2002; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2132 = _T_80 ? _GEN_2067 : _GEN_2003; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2133 = _T_80 ? _GEN_2068 : _GEN_2004; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2134 = _T_80 ? _GEN_2069 : _GEN_2005; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [4:0] _GEN_2136 = cnt[26] ? 5'hb : _GEN_1940; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 607:29]
  wire [42:0] _GEN_2137 = cnt[26] ? _GEN_2070 : _GEN_1941; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2138 = cnt[26] ? _GEN_2071 : _GEN_1942; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2139 = cnt[26] ? _GEN_2072 : _GEN_1943; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2140 = cnt[26] ? _GEN_2073 : _GEN_1944; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2141 = cnt[26] ? _GEN_2074 : _GEN_1945; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2142 = cnt[26] ? _GEN_2075 : _GEN_1946; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2143 = cnt[26] ? _GEN_2076 : _GEN_1947; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2144 = cnt[26] ? _GEN_2077 : _GEN_1948; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2145 = cnt[26] ? _GEN_2078 : _GEN_1949; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2146 = cnt[26] ? _GEN_2079 : _GEN_1950; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2147 = cnt[26] ? _GEN_2080 : _GEN_1951; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2148 = cnt[26] ? _GEN_2081 : _GEN_1952; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2149 = cnt[26] ? _GEN_2082 : _GEN_1953; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2150 = cnt[26] ? _GEN_2083 : _GEN_1954; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2151 = cnt[26] ? _GEN_2084 : _GEN_1955; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2152 = cnt[26] ? _GEN_2085 : _GEN_1956; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2153 = cnt[26] ? _GEN_2086 : _GEN_1957; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2154 = cnt[26] ? _GEN_2087 : _GEN_1958; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2155 = cnt[26] ? _GEN_2088 : _GEN_1959; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2156 = cnt[26] ? _GEN_2089 : _GEN_1960; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2157 = cnt[26] ? _GEN_2090 : _GEN_1961; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2158 = cnt[26] ? _GEN_2091 : _GEN_1962; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2159 = cnt[26] ? _GEN_2092 : _GEN_1963; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2160 = cnt[26] ? _GEN_2093 : _GEN_1964; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2161 = cnt[26] ? _GEN_2094 : _GEN_1965; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2162 = cnt[26] ? _GEN_2095 : _GEN_1966; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2163 = cnt[26] ? _GEN_2096 : _GEN_1967; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2164 = cnt[26] ? _GEN_2097 : _GEN_1968; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2165 = cnt[26] ? _GEN_2098 : _GEN_1969; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2166 = cnt[26] ? _GEN_2099 : _GEN_1970; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2167 = cnt[26] ? _GEN_2100 : _GEN_1971; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2168 = cnt[26] ? _GEN_2101 : _GEN_1972; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2169 = cnt[26] ? _GEN_2102 : _GEN_1973; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2170 = cnt[26] ? _GEN_2103 : _GEN_1974; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2171 = cnt[26] ? _GEN_2104 : _GEN_1975; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2172 = cnt[26] ? _GEN_2105 : _GEN_1976; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2173 = cnt[26] ? _GEN_2106 : _GEN_1977; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2174 = cnt[26] ? _GEN_2107 : _GEN_1978; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2175 = cnt[26] ? _GEN_2108 : _GEN_1979; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2176 = cnt[26] ? _GEN_2109 : _GEN_1980; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2177 = cnt[26] ? _GEN_2110 : _GEN_1981; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2178 = cnt[26] ? _GEN_2111 : _GEN_1982; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2179 = cnt[26] ? _GEN_2112 : _GEN_1983; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2180 = cnt[26] ? _GEN_2113 : _GEN_1984; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2181 = cnt[26] ? _GEN_2114 : _GEN_1985; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2182 = cnt[26] ? _GEN_2115 : _GEN_1986; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2183 = cnt[26] ? _GEN_2116 : _GEN_1987; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2184 = cnt[26] ? _GEN_2117 : _GEN_1988; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2185 = cnt[26] ? _GEN_2118 : _GEN_1989; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2186 = cnt[26] ? _GEN_2119 : _GEN_1990; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2187 = cnt[26] ? _GEN_2120 : _GEN_1991; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2188 = cnt[26] ? _GEN_2121 : _GEN_1992; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2189 = cnt[26] ? _GEN_2122 : _GEN_1993; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2190 = cnt[26] ? _GEN_2123 : _GEN_1994; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2191 = cnt[26] ? _GEN_2124 : _GEN_1995; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2192 = cnt[26] ? _GEN_2125 : _GEN_1996; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2193 = cnt[26] ? _GEN_2126 : _GEN_1997; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2194 = cnt[26] ? _GEN_2127 : _GEN_1998; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2195 = cnt[26] ? _GEN_2128 : _GEN_1999; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2196 = cnt[26] ? _GEN_2129 : _GEN_2000; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2197 = cnt[26] ? _GEN_2130 : _GEN_2001; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2198 = cnt[26] ? _GEN_2131 : _GEN_2002; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2199 = cnt[26] ? _GEN_2132 : _GEN_2003; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2200 = cnt[26] ? _GEN_2133 : _GEN_2004; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2201 = cnt[26] ? _GEN_2134 : _GEN_2005; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [8:0] _T_310 = pgbuf_cpu_pos[11:3] + 9'h6; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:77]
  wire [63:0] _GEN_2202 = 6'h0 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2138; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2203 = 6'h1 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2139; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2204 = 6'h2 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2140; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2205 = 6'h3 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2141; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2206 = 6'h4 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2142; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2207 = 6'h5 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2143; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2208 = 6'h6 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2144; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2209 = 6'h7 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2145; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2210 = 6'h8 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2146; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2211 = 6'h9 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2147; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2212 = 6'ha == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2148; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2213 = 6'hb == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2149; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2214 = 6'hc == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2150; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2215 = 6'hd == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2151; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2216 = 6'he == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2152; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2217 = 6'hf == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2153; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2218 = 6'h10 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2154; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2219 = 6'h11 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2155; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2220 = 6'h12 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2156; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2221 = 6'h13 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2157; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2222 = 6'h14 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2158; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2223 = 6'h15 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2159; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2224 = 6'h16 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2160; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2225 = 6'h17 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2161; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2226 = 6'h18 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2162; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2227 = 6'h19 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2163; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2228 = 6'h1a == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2164; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2229 = 6'h1b == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2165; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2230 = 6'h1c == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2166; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2231 = 6'h1d == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2167; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2232 = 6'h1e == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2168; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2233 = 6'h1f == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2169; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2234 = 6'h20 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2170; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2235 = 6'h21 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2171; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2236 = 6'h22 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2172; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2237 = 6'h23 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2173; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2238 = 6'h24 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2174; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2239 = 6'h25 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2175; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2240 = 6'h26 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2176; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2241 = 6'h27 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2177; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2242 = 6'h28 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2178; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2243 = 6'h29 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2179; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2244 = 6'h2a == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2180; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2245 = 6'h2b == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2181; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2246 = 6'h2c == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2182; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2247 = 6'h2d == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2183; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2248 = 6'h2e == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2184; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2249 = 6'h2f == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2185; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2250 = 6'h30 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2186; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2251 = 6'h31 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2187; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2252 = 6'h32 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2188; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2253 = 6'h33 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2189; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2254 = 6'h34 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2190; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2255 = 6'h35 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2191; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2256 = 6'h36 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2192; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2257 = 6'h37 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2193; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2258 = 6'h38 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2194; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2259 = 6'h39 == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2195; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2260 = 6'h3a == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2196; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2261 = 6'h3b == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2197; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2262 = 6'h3c == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2198; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2263 = 6'h3d == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2199; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2264 = 6'h3e == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2200; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2265 = 6'h3f == _T_310[5:0] ? io_cpu_0_regacc_rdata : _GEN_2201; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [42:0] _GEN_2266 = _T_80 ? _cnt_T : _GEN_2137; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_2267 = _T_80 ? _GEN_2202 : _GEN_2138; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2268 = _T_80 ? _GEN_2203 : _GEN_2139; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2269 = _T_80 ? _GEN_2204 : _GEN_2140; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2270 = _T_80 ? _GEN_2205 : _GEN_2141; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2271 = _T_80 ? _GEN_2206 : _GEN_2142; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2272 = _T_80 ? _GEN_2207 : _GEN_2143; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2273 = _T_80 ? _GEN_2208 : _GEN_2144; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2274 = _T_80 ? _GEN_2209 : _GEN_2145; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2275 = _T_80 ? _GEN_2210 : _GEN_2146; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2276 = _T_80 ? _GEN_2211 : _GEN_2147; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2277 = _T_80 ? _GEN_2212 : _GEN_2148; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2278 = _T_80 ? _GEN_2213 : _GEN_2149; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2279 = _T_80 ? _GEN_2214 : _GEN_2150; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2280 = _T_80 ? _GEN_2215 : _GEN_2151; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2281 = _T_80 ? _GEN_2216 : _GEN_2152; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2282 = _T_80 ? _GEN_2217 : _GEN_2153; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2283 = _T_80 ? _GEN_2218 : _GEN_2154; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2284 = _T_80 ? _GEN_2219 : _GEN_2155; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2285 = _T_80 ? _GEN_2220 : _GEN_2156; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2286 = _T_80 ? _GEN_2221 : _GEN_2157; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2287 = _T_80 ? _GEN_2222 : _GEN_2158; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2288 = _T_80 ? _GEN_2223 : _GEN_2159; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2289 = _T_80 ? _GEN_2224 : _GEN_2160; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2290 = _T_80 ? _GEN_2225 : _GEN_2161; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2291 = _T_80 ? _GEN_2226 : _GEN_2162; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2292 = _T_80 ? _GEN_2227 : _GEN_2163; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2293 = _T_80 ? _GEN_2228 : _GEN_2164; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2294 = _T_80 ? _GEN_2229 : _GEN_2165; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2295 = _T_80 ? _GEN_2230 : _GEN_2166; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2296 = _T_80 ? _GEN_2231 : _GEN_2167; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2297 = _T_80 ? _GEN_2232 : _GEN_2168; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2298 = _T_80 ? _GEN_2233 : _GEN_2169; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2299 = _T_80 ? _GEN_2234 : _GEN_2170; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2300 = _T_80 ? _GEN_2235 : _GEN_2171; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2301 = _T_80 ? _GEN_2236 : _GEN_2172; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2302 = _T_80 ? _GEN_2237 : _GEN_2173; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2303 = _T_80 ? _GEN_2238 : _GEN_2174; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2304 = _T_80 ? _GEN_2239 : _GEN_2175; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2305 = _T_80 ? _GEN_2240 : _GEN_2176; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2306 = _T_80 ? _GEN_2241 : _GEN_2177; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2307 = _T_80 ? _GEN_2242 : _GEN_2178; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2308 = _T_80 ? _GEN_2243 : _GEN_2179; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2309 = _T_80 ? _GEN_2244 : _GEN_2180; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2310 = _T_80 ? _GEN_2245 : _GEN_2181; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2311 = _T_80 ? _GEN_2246 : _GEN_2182; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2312 = _T_80 ? _GEN_2247 : _GEN_2183; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2313 = _T_80 ? _GEN_2248 : _GEN_2184; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2314 = _T_80 ? _GEN_2249 : _GEN_2185; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2315 = _T_80 ? _GEN_2250 : _GEN_2186; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2316 = _T_80 ? _GEN_2251 : _GEN_2187; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2317 = _T_80 ? _GEN_2252 : _GEN_2188; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2318 = _T_80 ? _GEN_2253 : _GEN_2189; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2319 = _T_80 ? _GEN_2254 : _GEN_2190; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2320 = _T_80 ? _GEN_2255 : _GEN_2191; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2321 = _T_80 ? _GEN_2256 : _GEN_2192; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2322 = _T_80 ? _GEN_2257 : _GEN_2193; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2323 = _T_80 ? _GEN_2258 : _GEN_2194; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2324 = _T_80 ? _GEN_2259 : _GEN_2195; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2325 = _T_80 ? _GEN_2260 : _GEN_2196; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2326 = _T_80 ? _GEN_2261 : _GEN_2197; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2327 = _T_80 ? _GEN_2262 : _GEN_2198; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2328 = _T_80 ? _GEN_2263 : _GEN_2199; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2329 = _T_80 ? _GEN_2264 : _GEN_2200; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2330 = _T_80 ? _GEN_2265 : _GEN_2201; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [4:0] _GEN_2332 = cnt[27] ? 5'hc : _GEN_2136; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 607:29]
  wire [42:0] _GEN_2333 = cnt[27] ? _GEN_2266 : _GEN_2137; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2334 = cnt[27] ? _GEN_2267 : _GEN_2138; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2335 = cnt[27] ? _GEN_2268 : _GEN_2139; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2336 = cnt[27] ? _GEN_2269 : _GEN_2140; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2337 = cnt[27] ? _GEN_2270 : _GEN_2141; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2338 = cnt[27] ? _GEN_2271 : _GEN_2142; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2339 = cnt[27] ? _GEN_2272 : _GEN_2143; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2340 = cnt[27] ? _GEN_2273 : _GEN_2144; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2341 = cnt[27] ? _GEN_2274 : _GEN_2145; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2342 = cnt[27] ? _GEN_2275 : _GEN_2146; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2343 = cnt[27] ? _GEN_2276 : _GEN_2147; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2344 = cnt[27] ? _GEN_2277 : _GEN_2148; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2345 = cnt[27] ? _GEN_2278 : _GEN_2149; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2346 = cnt[27] ? _GEN_2279 : _GEN_2150; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2347 = cnt[27] ? _GEN_2280 : _GEN_2151; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2348 = cnt[27] ? _GEN_2281 : _GEN_2152; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2349 = cnt[27] ? _GEN_2282 : _GEN_2153; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2350 = cnt[27] ? _GEN_2283 : _GEN_2154; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2351 = cnt[27] ? _GEN_2284 : _GEN_2155; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2352 = cnt[27] ? _GEN_2285 : _GEN_2156; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2353 = cnt[27] ? _GEN_2286 : _GEN_2157; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2354 = cnt[27] ? _GEN_2287 : _GEN_2158; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2355 = cnt[27] ? _GEN_2288 : _GEN_2159; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2356 = cnt[27] ? _GEN_2289 : _GEN_2160; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2357 = cnt[27] ? _GEN_2290 : _GEN_2161; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2358 = cnt[27] ? _GEN_2291 : _GEN_2162; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2359 = cnt[27] ? _GEN_2292 : _GEN_2163; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2360 = cnt[27] ? _GEN_2293 : _GEN_2164; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2361 = cnt[27] ? _GEN_2294 : _GEN_2165; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2362 = cnt[27] ? _GEN_2295 : _GEN_2166; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2363 = cnt[27] ? _GEN_2296 : _GEN_2167; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2364 = cnt[27] ? _GEN_2297 : _GEN_2168; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2365 = cnt[27] ? _GEN_2298 : _GEN_2169; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2366 = cnt[27] ? _GEN_2299 : _GEN_2170; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2367 = cnt[27] ? _GEN_2300 : _GEN_2171; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2368 = cnt[27] ? _GEN_2301 : _GEN_2172; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2369 = cnt[27] ? _GEN_2302 : _GEN_2173; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2370 = cnt[27] ? _GEN_2303 : _GEN_2174; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2371 = cnt[27] ? _GEN_2304 : _GEN_2175; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2372 = cnt[27] ? _GEN_2305 : _GEN_2176; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2373 = cnt[27] ? _GEN_2306 : _GEN_2177; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2374 = cnt[27] ? _GEN_2307 : _GEN_2178; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2375 = cnt[27] ? _GEN_2308 : _GEN_2179; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2376 = cnt[27] ? _GEN_2309 : _GEN_2180; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2377 = cnt[27] ? _GEN_2310 : _GEN_2181; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2378 = cnt[27] ? _GEN_2311 : _GEN_2182; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2379 = cnt[27] ? _GEN_2312 : _GEN_2183; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2380 = cnt[27] ? _GEN_2313 : _GEN_2184; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2381 = cnt[27] ? _GEN_2314 : _GEN_2185; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2382 = cnt[27] ? _GEN_2315 : _GEN_2186; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2383 = cnt[27] ? _GEN_2316 : _GEN_2187; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2384 = cnt[27] ? _GEN_2317 : _GEN_2188; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2385 = cnt[27] ? _GEN_2318 : _GEN_2189; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2386 = cnt[27] ? _GEN_2319 : _GEN_2190; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2387 = cnt[27] ? _GEN_2320 : _GEN_2191; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2388 = cnt[27] ? _GEN_2321 : _GEN_2192; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2389 = cnt[27] ? _GEN_2322 : _GEN_2193; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2390 = cnt[27] ? _GEN_2323 : _GEN_2194; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2391 = cnt[27] ? _GEN_2324 : _GEN_2195; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2392 = cnt[27] ? _GEN_2325 : _GEN_2196; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2393 = cnt[27] ? _GEN_2326 : _GEN_2197; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2394 = cnt[27] ? _GEN_2327 : _GEN_2198; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2395 = cnt[27] ? _GEN_2328 : _GEN_2199; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2396 = cnt[27] ? _GEN_2329 : _GEN_2200; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2397 = cnt[27] ? _GEN_2330 : _GEN_2201; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [8:0] _T_316 = pgbuf_cpu_pos[11:3] + 9'h7; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:77]
  wire [63:0] _GEN_2398 = 6'h0 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2334; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2399 = 6'h1 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2335; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2400 = 6'h2 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2336; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2401 = 6'h3 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2337; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2402 = 6'h4 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2338; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2403 = 6'h5 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2339; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2404 = 6'h6 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2340; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2405 = 6'h7 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2341; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2406 = 6'h8 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2342; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2407 = 6'h9 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2343; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2408 = 6'ha == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2344; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2409 = 6'hb == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2345; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2410 = 6'hc == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2346; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2411 = 6'hd == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2347; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2412 = 6'he == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2348; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2413 = 6'hf == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2349; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2414 = 6'h10 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2350; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2415 = 6'h11 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2351; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2416 = 6'h12 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2352; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2417 = 6'h13 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2353; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2418 = 6'h14 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2354; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2419 = 6'h15 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2355; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2420 = 6'h16 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2356; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2421 = 6'h17 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2357; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2422 = 6'h18 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2358; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2423 = 6'h19 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2359; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2424 = 6'h1a == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2360; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2425 = 6'h1b == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2361; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2426 = 6'h1c == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2362; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2427 = 6'h1d == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2363; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2428 = 6'h1e == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2364; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2429 = 6'h1f == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2365; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2430 = 6'h20 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2366; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2431 = 6'h21 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2367; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2432 = 6'h22 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2368; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2433 = 6'h23 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2369; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2434 = 6'h24 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2370; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2435 = 6'h25 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2371; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2436 = 6'h26 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2372; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2437 = 6'h27 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2373; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2438 = 6'h28 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2374; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2439 = 6'h29 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2375; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2440 = 6'h2a == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2376; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2441 = 6'h2b == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2377; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2442 = 6'h2c == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2378; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2443 = 6'h2d == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2379; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2444 = 6'h2e == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2380; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2445 = 6'h2f == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2381; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2446 = 6'h30 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2382; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2447 = 6'h31 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2383; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2448 = 6'h32 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2384; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2449 = 6'h33 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2385; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2450 = 6'h34 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2386; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2451 = 6'h35 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2387; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2452 = 6'h36 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2388; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2453 = 6'h37 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2389; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2454 = 6'h38 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2390; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2455 = 6'h39 == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2391; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2456 = 6'h3a == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2392; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2457 = 6'h3b == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2393; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2458 = 6'h3c == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2394; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2459 = 6'h3d == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2395; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2460 = 6'h3e == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2396; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [63:0] _GEN_2461 = 6'h3f == _T_316[5:0] ? io_cpu_0_regacc_rdata : _GEN_2397; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:{17,17}]
  wire [42:0] _GEN_2462 = _T_80 ? _cnt_T : _GEN_2333; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [63:0] _GEN_2463 = _T_80 ? _GEN_2398 : _GEN_2334; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2464 = _T_80 ? _GEN_2399 : _GEN_2335; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2465 = _T_80 ? _GEN_2400 : _GEN_2336; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2466 = _T_80 ? _GEN_2401 : _GEN_2337; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2467 = _T_80 ? _GEN_2402 : _GEN_2338; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2468 = _T_80 ? _GEN_2403 : _GEN_2339; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2469 = _T_80 ? _GEN_2404 : _GEN_2340; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2470 = _T_80 ? _GEN_2405 : _GEN_2341; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2471 = _T_80 ? _GEN_2406 : _GEN_2342; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2472 = _T_80 ? _GEN_2407 : _GEN_2343; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2473 = _T_80 ? _GEN_2408 : _GEN_2344; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2474 = _T_80 ? _GEN_2409 : _GEN_2345; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2475 = _T_80 ? _GEN_2410 : _GEN_2346; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2476 = _T_80 ? _GEN_2411 : _GEN_2347; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2477 = _T_80 ? _GEN_2412 : _GEN_2348; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2478 = _T_80 ? _GEN_2413 : _GEN_2349; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2479 = _T_80 ? _GEN_2414 : _GEN_2350; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2480 = _T_80 ? _GEN_2415 : _GEN_2351; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2481 = _T_80 ? _GEN_2416 : _GEN_2352; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2482 = _T_80 ? _GEN_2417 : _GEN_2353; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2483 = _T_80 ? _GEN_2418 : _GEN_2354; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2484 = _T_80 ? _GEN_2419 : _GEN_2355; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2485 = _T_80 ? _GEN_2420 : _GEN_2356; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2486 = _T_80 ? _GEN_2421 : _GEN_2357; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2487 = _T_80 ? _GEN_2422 : _GEN_2358; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2488 = _T_80 ? _GEN_2423 : _GEN_2359; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2489 = _T_80 ? _GEN_2424 : _GEN_2360; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2490 = _T_80 ? _GEN_2425 : _GEN_2361; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2491 = _T_80 ? _GEN_2426 : _GEN_2362; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2492 = _T_80 ? _GEN_2427 : _GEN_2363; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2493 = _T_80 ? _GEN_2428 : _GEN_2364; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2494 = _T_80 ? _GEN_2429 : _GEN_2365; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2495 = _T_80 ? _GEN_2430 : _GEN_2366; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2496 = _T_80 ? _GEN_2431 : _GEN_2367; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2497 = _T_80 ? _GEN_2432 : _GEN_2368; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2498 = _T_80 ? _GEN_2433 : _GEN_2369; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2499 = _T_80 ? _GEN_2434 : _GEN_2370; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2500 = _T_80 ? _GEN_2435 : _GEN_2371; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2501 = _T_80 ? _GEN_2436 : _GEN_2372; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2502 = _T_80 ? _GEN_2437 : _GEN_2373; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2503 = _T_80 ? _GEN_2438 : _GEN_2374; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2504 = _T_80 ? _GEN_2439 : _GEN_2375; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2505 = _T_80 ? _GEN_2440 : _GEN_2376; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2506 = _T_80 ? _GEN_2441 : _GEN_2377; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2507 = _T_80 ? _GEN_2442 : _GEN_2378; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2508 = _T_80 ? _GEN_2443 : _GEN_2379; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2509 = _T_80 ? _GEN_2444 : _GEN_2380; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2510 = _T_80 ? _GEN_2445 : _GEN_2381; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2511 = _T_80 ? _GEN_2446 : _GEN_2382; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2512 = _T_80 ? _GEN_2447 : _GEN_2383; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2513 = _T_80 ? _GEN_2448 : _GEN_2384; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2514 = _T_80 ? _GEN_2449 : _GEN_2385; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2515 = _T_80 ? _GEN_2450 : _GEN_2386; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2516 = _T_80 ? _GEN_2451 : _GEN_2387; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2517 = _T_80 ? _GEN_2452 : _GEN_2388; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2518 = _T_80 ? _GEN_2453 : _GEN_2389; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2519 = _T_80 ? _GEN_2454 : _GEN_2390; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2520 = _T_80 ? _GEN_2455 : _GEN_2391; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2521 = _T_80 ? _GEN_2456 : _GEN_2392; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2522 = _T_80 ? _GEN_2457 : _GEN_2393; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2523 = _T_80 ? _GEN_2458 : _GEN_2394; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2524 = _T_80 ? _GEN_2459 : _GEN_2395; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2525 = _T_80 ? _GEN_2460 : _GEN_2396; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire [63:0] _GEN_2526 = _T_80 ? _GEN_2461 : _GEN_2397; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
  wire  _GEN_2527 = cnt[28] | (cnt[27] | (cnt[26] | (cnt[25] | (cnt[24] | (cnt[23] | (cnt[22] | (cnt[21] | _GEN_974)))))
    )); // @[src/main/scala/nulctrl/NulCtrlMP.scala 270:27 607:29]
  wire [4:0] _GEN_2528 = cnt[28] ? 5'hd : _GEN_2332; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 607:29]
  wire [42:0] _GEN_2529 = cnt[28] ? _GEN_2462 : _GEN_2333; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2530 = cnt[28] ? _GEN_2463 : _GEN_2334; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2531 = cnt[28] ? _GEN_2464 : _GEN_2335; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2532 = cnt[28] ? _GEN_2465 : _GEN_2336; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2533 = cnt[28] ? _GEN_2466 : _GEN_2337; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2534 = cnt[28] ? _GEN_2467 : _GEN_2338; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2535 = cnt[28] ? _GEN_2468 : _GEN_2339; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2536 = cnt[28] ? _GEN_2469 : _GEN_2340; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2537 = cnt[28] ? _GEN_2470 : _GEN_2341; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2538 = cnt[28] ? _GEN_2471 : _GEN_2342; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2539 = cnt[28] ? _GEN_2472 : _GEN_2343; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2540 = cnt[28] ? _GEN_2473 : _GEN_2344; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2541 = cnt[28] ? _GEN_2474 : _GEN_2345; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2542 = cnt[28] ? _GEN_2475 : _GEN_2346; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2543 = cnt[28] ? _GEN_2476 : _GEN_2347; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2544 = cnt[28] ? _GEN_2477 : _GEN_2348; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2545 = cnt[28] ? _GEN_2478 : _GEN_2349; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2546 = cnt[28] ? _GEN_2479 : _GEN_2350; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2547 = cnt[28] ? _GEN_2480 : _GEN_2351; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2548 = cnt[28] ? _GEN_2481 : _GEN_2352; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2549 = cnt[28] ? _GEN_2482 : _GEN_2353; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2550 = cnt[28] ? _GEN_2483 : _GEN_2354; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2551 = cnt[28] ? _GEN_2484 : _GEN_2355; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2552 = cnt[28] ? _GEN_2485 : _GEN_2356; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2553 = cnt[28] ? _GEN_2486 : _GEN_2357; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2554 = cnt[28] ? _GEN_2487 : _GEN_2358; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2555 = cnt[28] ? _GEN_2488 : _GEN_2359; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2556 = cnt[28] ? _GEN_2489 : _GEN_2360; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2557 = cnt[28] ? _GEN_2490 : _GEN_2361; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2558 = cnt[28] ? _GEN_2491 : _GEN_2362; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2559 = cnt[28] ? _GEN_2492 : _GEN_2363; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2560 = cnt[28] ? _GEN_2493 : _GEN_2364; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2561 = cnt[28] ? _GEN_2494 : _GEN_2365; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2562 = cnt[28] ? _GEN_2495 : _GEN_2366; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2563 = cnt[28] ? _GEN_2496 : _GEN_2367; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2564 = cnt[28] ? _GEN_2497 : _GEN_2368; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2565 = cnt[28] ? _GEN_2498 : _GEN_2369; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2566 = cnt[28] ? _GEN_2499 : _GEN_2370; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2567 = cnt[28] ? _GEN_2500 : _GEN_2371; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2568 = cnt[28] ? _GEN_2501 : _GEN_2372; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2569 = cnt[28] ? _GEN_2502 : _GEN_2373; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2570 = cnt[28] ? _GEN_2503 : _GEN_2374; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2571 = cnt[28] ? _GEN_2504 : _GEN_2375; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2572 = cnt[28] ? _GEN_2505 : _GEN_2376; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2573 = cnt[28] ? _GEN_2506 : _GEN_2377; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2574 = cnt[28] ? _GEN_2507 : _GEN_2378; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2575 = cnt[28] ? _GEN_2508 : _GEN_2379; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2576 = cnt[28] ? _GEN_2509 : _GEN_2380; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2577 = cnt[28] ? _GEN_2510 : _GEN_2381; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2578 = cnt[28] ? _GEN_2511 : _GEN_2382; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2579 = cnt[28] ? _GEN_2512 : _GEN_2383; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2580 = cnt[28] ? _GEN_2513 : _GEN_2384; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2581 = cnt[28] ? _GEN_2514 : _GEN_2385; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2582 = cnt[28] ? _GEN_2515 : _GEN_2386; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2583 = cnt[28] ? _GEN_2516 : _GEN_2387; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2584 = cnt[28] ? _GEN_2517 : _GEN_2388; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2585 = cnt[28] ? _GEN_2518 : _GEN_2389; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2586 = cnt[28] ? _GEN_2519 : _GEN_2390; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2587 = cnt[28] ? _GEN_2520 : _GEN_2391; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2588 = cnt[28] ? _GEN_2521 : _GEN_2392; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2589 = cnt[28] ? _GEN_2522 : _GEN_2393; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2590 = cnt[28] ? _GEN_2523 : _GEN_2394; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2591 = cnt[28] ? _GEN_2524 : _GEN_2395; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2592 = cnt[28] ? _GEN_2525 : _GEN_2396; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire [63:0] _GEN_2593 = cnt[28] ? _GEN_2526 : _GEN_2397; // @[src/main/scala/nulctrl/NulCtrlMP.scala 607:29]
  wire  _T_320 = pgbuf_cpu_pos == 12'h1c0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 610:32]
  wire [42:0] _GEN_2594 = pgbuf_cpu_pos == 12'h1c0 ? _cnt_T : 43'h800; // @[src/main/scala/nulctrl/NulCtrlMP.scala 610:43 611:21 613:21]
  wire [11:0] _pgbuf_cpu_pos_T_1 = pgbuf_cpu_pos + 12'h40; // @[src/main/scala/nulctrl/NulCtrlMP.scala 615:44]
  wire [42:0] _GEN_2595 = cnt[29] ? _GEN_2594 : _GEN_2529; // @[src/main/scala/nulctrl/NulCtrlMP.scala 609:23]
  wire [11:0] _GEN_2596 = cnt[29] ? _pgbuf_cpu_pos_T_1 : pgbuf_cpu_pos; // @[src/main/scala/nulctrl/NulCtrlMP.scala 609:23 615:27 584:32]
  wire [42:0] _GEN_2597 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_2595; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_2598 = cnt[30] | _GEN_1020; // @[src/main/scala/nulctrl/NulCtrlMP.scala 617:23 313:24]
  wire [31:0] _GEN_2599 = cnt[30] ? 32'h330000f : _GEN_1021; // @[src/main/scala/nulctrl/NulCtrlMP.scala 617:23 314:28]
  wire [42:0] _GEN_2600 = cnt[30] ? _GEN_2597 : _GEN_2595; // @[src/main/scala/nulctrl/NulCtrlMP.scala 617:23]
  wire [42:0] _GEN_2601 = ~io_cpu_0_inst64_busy ? _cnt_T : _GEN_2600; // @[src/main/scala/nulctrl/NulCtrlMP.scala 321:36 322:17]
  wire  _GEN_2602 = cnt[31] | _GEN_1024; // @[src/main/scala/nulctrl/NulCtrlMP.scala 618:23 320:30]
  wire [42:0] _GEN_2603 = cnt[31] ? _GEN_2601 : _GEN_2600; // @[src/main/scala/nulctrl/NulCtrlMP.scala 618:23]
  wire [42:0] _GEN_2604 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_2603; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_2606 = cnt[32] ? 5'h5 : _GEN_2528; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_2607 = cnt[32] ? regback_0 : _GEN_985; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_2608 = cnt[32] ? _GEN_2604 : _GEN_2603; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_2609 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_2608; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_2611 = cnt[33] ? 5'h6 : _GEN_2606; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_2612 = cnt[33] ? regback_1 : _GEN_2607; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_2613 = cnt[33] ? _GEN_2609 : _GEN_2608; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_2614 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_2613; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_2616 = cnt[34] ? 5'h7 : _GEN_2611; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_2617 = cnt[34] ? regback_2 : _GEN_2612; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_2618 = cnt[34] ? _GEN_2614 : _GEN_2613; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_2619 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_2618; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_2621 = cnt[35] ? 5'h8 : _GEN_2616; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_2622 = cnt[35] ? regback_3 : _GEN_2617; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_2623 = cnt[35] ? _GEN_2619 : _GEN_2618; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_2624 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_2623; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_2626 = cnt[36] ? 5'h9 : _GEN_2621; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_2627 = cnt[36] ? regback_4 : _GEN_2622; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_2628 = cnt[36] ? _GEN_2624 : _GEN_2623; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_2629 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_2628; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_2631 = cnt[37] ? 5'ha : _GEN_2626; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_2632 = cnt[37] ? regback_5 : _GEN_2627; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_2633 = cnt[37] ? _GEN_2629 : _GEN_2628; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_2634 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_2633; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_2636 = cnt[38] ? 5'hb : _GEN_2631; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_2637 = cnt[38] ? regback_6 : _GEN_2632; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_2638 = cnt[38] ? _GEN_2634 : _GEN_2633; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_2639 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_2638; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_2641 = cnt[39] ? 5'hc : _GEN_2636; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_2642 = cnt[39] ? regback_7 : _GEN_2637; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_2643 = cnt[39] ? _GEN_2639 : _GEN_2638; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_2644 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_2643; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire  _GEN_2645 = cnt[40] | (cnt[39] | (cnt[38] | (cnt[37] | (cnt[36] | (cnt[35] | (cnt[34] | (cnt[33] | (cnt[32] |
    _GEN_983)))))))); // @[src/main/scala/nulctrl/NulCtrlMP.scala 288:27 332:32]
  wire [4:0] _GEN_2646 = cnt[40] ? 5'hd : _GEN_2641; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_2647 = cnt[40] ? regback_8 : _GEN_2642; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_2648 = cnt[40] ? _GEN_2644 : _GEN_2643; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_2649 = pgbuf_cpu_pos == pgbuf_uart_pos ? 43'h1 : _GEN_2648; // @[src/main/scala/nulctrl/NulCtrlMP.scala 621:52 622:21]
  wire [4:0] _GEN_2650 = pgbuf_cpu_pos == pgbuf_uart_pos ? 5'h1f : _GEN_923; // @[src/main/scala/nulctrl/NulCtrlMP.scala 621:52 623:23]
  wire [11:0] _GEN_2651 = pgbuf_cpu_pos == pgbuf_uart_pos ? 12'h0 : _GEN_2596; // @[src/main/scala/nulctrl/NulCtrlMP.scala 621:52 624:31]
  wire [11:0] _GEN_2652 = pgbuf_cpu_pos == pgbuf_uart_pos ? 12'h0 : pgbuf_uart_pos; // @[src/main/scala/nulctrl/NulCtrlMP.scala 621:52 625:32 583:33]
  wire [42:0] _GEN_2653 = cnt[41] ? _GEN_2649 : _GEN_2648; // @[src/main/scala/nulctrl/NulCtrlMP.scala 620:23]
  wire [4:0] _GEN_2654 = cnt[41] ? _GEN_2650 : _GEN_923; // @[src/main/scala/nulctrl/NulCtrlMP.scala 620:23]
  wire [11:0] _GEN_2655 = cnt[41] ? _GEN_2651 : _GEN_2596; // @[src/main/scala/nulctrl/NulCtrlMP.scala 620:23]
  wire [11:0] _GEN_2656 = cnt[41] ? _GEN_2652 : pgbuf_uart_pos; // @[src/main/scala/nulctrl/NulCtrlMP.scala 620:23 583:33]
  wire [6:0] shift = pgbuf_uart_pos[2:0] * 4'h8; // @[src/main/scala/nulctrl/NulCtrlMP.scala 632:46]
  wire [63:0] _GEN_2658 = 6'h1 == pgbuf_uart_pos[8:3] ? pgbuf_div8_1 : pgbuf_div8_0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2659 = 6'h2 == pgbuf_uart_pos[8:3] ? pgbuf_div8_2 : _GEN_2658; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2660 = 6'h3 == pgbuf_uart_pos[8:3] ? pgbuf_div8_3 : _GEN_2659; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2661 = 6'h4 == pgbuf_uart_pos[8:3] ? pgbuf_div8_4 : _GEN_2660; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2662 = 6'h5 == pgbuf_uart_pos[8:3] ? pgbuf_div8_5 : _GEN_2661; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2663 = 6'h6 == pgbuf_uart_pos[8:3] ? pgbuf_div8_6 : _GEN_2662; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2664 = 6'h7 == pgbuf_uart_pos[8:3] ? pgbuf_div8_7 : _GEN_2663; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2665 = 6'h8 == pgbuf_uart_pos[8:3] ? pgbuf_div8_8 : _GEN_2664; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2666 = 6'h9 == pgbuf_uart_pos[8:3] ? pgbuf_div8_9 : _GEN_2665; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2667 = 6'ha == pgbuf_uart_pos[8:3] ? pgbuf_div8_10 : _GEN_2666; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2668 = 6'hb == pgbuf_uart_pos[8:3] ? pgbuf_div8_11 : _GEN_2667; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2669 = 6'hc == pgbuf_uart_pos[8:3] ? pgbuf_div8_12 : _GEN_2668; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2670 = 6'hd == pgbuf_uart_pos[8:3] ? pgbuf_div8_13 : _GEN_2669; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2671 = 6'he == pgbuf_uart_pos[8:3] ? pgbuf_div8_14 : _GEN_2670; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2672 = 6'hf == pgbuf_uart_pos[8:3] ? pgbuf_div8_15 : _GEN_2671; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2673 = 6'h10 == pgbuf_uart_pos[8:3] ? pgbuf_div8_16 : _GEN_2672; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2674 = 6'h11 == pgbuf_uart_pos[8:3] ? pgbuf_div8_17 : _GEN_2673; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2675 = 6'h12 == pgbuf_uart_pos[8:3] ? pgbuf_div8_18 : _GEN_2674; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2676 = 6'h13 == pgbuf_uart_pos[8:3] ? pgbuf_div8_19 : _GEN_2675; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2677 = 6'h14 == pgbuf_uart_pos[8:3] ? pgbuf_div8_20 : _GEN_2676; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2678 = 6'h15 == pgbuf_uart_pos[8:3] ? pgbuf_div8_21 : _GEN_2677; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2679 = 6'h16 == pgbuf_uart_pos[8:3] ? pgbuf_div8_22 : _GEN_2678; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2680 = 6'h17 == pgbuf_uart_pos[8:3] ? pgbuf_div8_23 : _GEN_2679; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2681 = 6'h18 == pgbuf_uart_pos[8:3] ? pgbuf_div8_24 : _GEN_2680; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2682 = 6'h19 == pgbuf_uart_pos[8:3] ? pgbuf_div8_25 : _GEN_2681; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2683 = 6'h1a == pgbuf_uart_pos[8:3] ? pgbuf_div8_26 : _GEN_2682; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2684 = 6'h1b == pgbuf_uart_pos[8:3] ? pgbuf_div8_27 : _GEN_2683; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2685 = 6'h1c == pgbuf_uart_pos[8:3] ? pgbuf_div8_28 : _GEN_2684; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2686 = 6'h1d == pgbuf_uart_pos[8:3] ? pgbuf_div8_29 : _GEN_2685; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2687 = 6'h1e == pgbuf_uart_pos[8:3] ? pgbuf_div8_30 : _GEN_2686; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2688 = 6'h1f == pgbuf_uart_pos[8:3] ? pgbuf_div8_31 : _GEN_2687; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2689 = 6'h20 == pgbuf_uart_pos[8:3] ? pgbuf_div8_32 : _GEN_2688; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2690 = 6'h21 == pgbuf_uart_pos[8:3] ? pgbuf_div8_33 : _GEN_2689; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2691 = 6'h22 == pgbuf_uart_pos[8:3] ? pgbuf_div8_34 : _GEN_2690; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2692 = 6'h23 == pgbuf_uart_pos[8:3] ? pgbuf_div8_35 : _GEN_2691; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2693 = 6'h24 == pgbuf_uart_pos[8:3] ? pgbuf_div8_36 : _GEN_2692; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2694 = 6'h25 == pgbuf_uart_pos[8:3] ? pgbuf_div8_37 : _GEN_2693; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2695 = 6'h26 == pgbuf_uart_pos[8:3] ? pgbuf_div8_38 : _GEN_2694; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2696 = 6'h27 == pgbuf_uart_pos[8:3] ? pgbuf_div8_39 : _GEN_2695; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2697 = 6'h28 == pgbuf_uart_pos[8:3] ? pgbuf_div8_40 : _GEN_2696; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2698 = 6'h29 == pgbuf_uart_pos[8:3] ? pgbuf_div8_41 : _GEN_2697; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2699 = 6'h2a == pgbuf_uart_pos[8:3] ? pgbuf_div8_42 : _GEN_2698; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2700 = 6'h2b == pgbuf_uart_pos[8:3] ? pgbuf_div8_43 : _GEN_2699; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2701 = 6'h2c == pgbuf_uart_pos[8:3] ? pgbuf_div8_44 : _GEN_2700; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2702 = 6'h2d == pgbuf_uart_pos[8:3] ? pgbuf_div8_45 : _GEN_2701; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2703 = 6'h2e == pgbuf_uart_pos[8:3] ? pgbuf_div8_46 : _GEN_2702; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2704 = 6'h2f == pgbuf_uart_pos[8:3] ? pgbuf_div8_47 : _GEN_2703; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2705 = 6'h30 == pgbuf_uart_pos[8:3] ? pgbuf_div8_48 : _GEN_2704; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2706 = 6'h31 == pgbuf_uart_pos[8:3] ? pgbuf_div8_49 : _GEN_2705; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2707 = 6'h32 == pgbuf_uart_pos[8:3] ? pgbuf_div8_50 : _GEN_2706; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2708 = 6'h33 == pgbuf_uart_pos[8:3] ? pgbuf_div8_51 : _GEN_2707; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2709 = 6'h34 == pgbuf_uart_pos[8:3] ? pgbuf_div8_52 : _GEN_2708; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2710 = 6'h35 == pgbuf_uart_pos[8:3] ? pgbuf_div8_53 : _GEN_2709; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2711 = 6'h36 == pgbuf_uart_pos[8:3] ? pgbuf_div8_54 : _GEN_2710; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2712 = 6'h37 == pgbuf_uart_pos[8:3] ? pgbuf_div8_55 : _GEN_2711; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2713 = 6'h38 == pgbuf_uart_pos[8:3] ? pgbuf_div8_56 : _GEN_2712; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2714 = 6'h39 == pgbuf_uart_pos[8:3] ? pgbuf_div8_57 : _GEN_2713; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2715 = 6'h3a == pgbuf_uart_pos[8:3] ? pgbuf_div8_58 : _GEN_2714; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2716 = 6'h3b == pgbuf_uart_pos[8:3] ? pgbuf_div8_59 : _GEN_2715; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2717 = 6'h3c == pgbuf_uart_pos[8:3] ? pgbuf_div8_60 : _GEN_2716; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2718 = 6'h3d == pgbuf_uart_pos[8:3] ? pgbuf_div8_61 : _GEN_2717; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2719 = 6'h3e == pgbuf_uart_pos[8:3] ? pgbuf_div8_62 : _GEN_2718; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _GEN_2720 = 6'h3f == pgbuf_uart_pos[8:3] ? pgbuf_div8_63 : _GEN_2719; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:{33,33}]
  wire [63:0] _io_tx_bits_T_3 = _GEN_2720 >> shift; // @[src/main/scala/nulctrl/NulCtrlMP.scala 633:33]
  wire [11:0] _pgbuf_uart_pos_T_1 = pgbuf_uart_pos + 12'h1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 635:50]
  wire [11:0] _GEN_2721 = io_tx_ready ? _pgbuf_uart_pos_T_1 : _GEN_2656; // @[src/main/scala/nulctrl/NulCtrlMP.scala 634:31 635:32]
  wire  _GEN_2722 = cnt[9:0] == 10'h0 & pgbuf_cpu_pos > pgbuf_uart_pos | _GEN_979; // @[src/main/scala/nulctrl/NulCtrlMP.scala 629:67 630:25]
  wire [7:0] _GEN_2723 = cnt[9:0] == 10'h0 & pgbuf_cpu_pos > pgbuf_uart_pos ? _io_tx_bits_T_3[7:0] : _GEN_980; // @[src/main/scala/nulctrl/NulCtrlMP.scala 629:67 633:24]
  wire [11:0] _GEN_2724 = cnt[9:0] == 10'h0 & pgbuf_cpu_pos > pgbuf_uart_pos ? _GEN_2721 : _GEN_2656; // @[src/main/scala/nulctrl/NulCtrlMP.scala 629:67]
  wire  _GEN_2725 = state == 5'h12 ? _GEN_2527 : _GEN_912; // @[src/main/scala/nulctrl/NulCtrlMP.scala 586:32]
  wire [4:0] _GEN_2726 = state == 5'h12 ? _GEN_2646 : _GEN_913; // @[src/main/scala/nulctrl/NulCtrlMP.scala 586:32]
  wire [42:0] _GEN_2727 = state == 5'h12 ? _GEN_2653 : _GEN_914; // @[src/main/scala/nulctrl/NulCtrlMP.scala 586:32]
  wire [63:0] _GEN_2728 = state == 5'h12 ? _GEN_929 : _GEN_915; // @[src/main/scala/nulctrl/NulCtrlMP.scala 586:32]
  wire [63:0] _GEN_2729 = state == 5'h12 ? _GEN_935 : _GEN_916; // @[src/main/scala/nulctrl/NulCtrlMP.scala 586:32]
  wire [63:0] _GEN_2730 = state == 5'h12 ? _GEN_941 : _GEN_587; // @[src/main/scala/nulctrl/NulCtrlMP.scala 586:32]
  wire [63:0] _GEN_2731 = state == 5'h12 ? _GEN_947 : regback_3; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26 586:32]
  wire [63:0] _GEN_2732 = state == 5'h12 ? _GEN_953 : regback_4; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26 586:32]
  wire [63:0] _GEN_2733 = state == 5'h12 ? _GEN_959 : regback_5; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26 586:32]
  wire [63:0] _GEN_2734 = state == 5'h12 ? _GEN_965 : regback_6; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26 586:32]
  wire [63:0] _GEN_2735 = state == 5'h12 ? _GEN_971 : regback_7; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26 586:32]
  wire [63:0] _GEN_2736 = state == 5'h12 ? _GEN_977 : regback_8; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26 586:32]
  wire  _GEN_2739 = state == 5'h12 ? _GEN_2645 : _GEN_917; // @[src/main/scala/nulctrl/NulCtrlMP.scala 586:32]
  wire [63:0] _GEN_2740 = state == 5'h12 ? _GEN_2647 : _GEN_918; // @[src/main/scala/nulctrl/NulCtrlMP.scala 586:32]
  wire  _GEN_2741 = state == 5'h12 ? _GEN_2598 : _GEN_919; // @[src/main/scala/nulctrl/NulCtrlMP.scala 586:32]
  wire [31:0] _GEN_2742 = state == 5'h12 ? _GEN_2599 : _GEN_920; // @[src/main/scala/nulctrl/NulCtrlMP.scala 586:32]
  wire  _GEN_2743 = state == 5'h12 ? _GEN_2602 : _GEN_921; // @[src/main/scala/nulctrl/NulCtrlMP.scala 586:32]
  wire [63:0] _GEN_2744 = state == 5'h12 ? _GEN_2530 : pgbuf_div8_0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2745 = state == 5'h12 ? _GEN_2531 : pgbuf_div8_1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2746 = state == 5'h12 ? _GEN_2532 : pgbuf_div8_2; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2747 = state == 5'h12 ? _GEN_2533 : pgbuf_div8_3; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2748 = state == 5'h12 ? _GEN_2534 : pgbuf_div8_4; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2749 = state == 5'h12 ? _GEN_2535 : pgbuf_div8_5; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2750 = state == 5'h12 ? _GEN_2536 : pgbuf_div8_6; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2751 = state == 5'h12 ? _GEN_2537 : pgbuf_div8_7; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2752 = state == 5'h12 ? _GEN_2538 : pgbuf_div8_8; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2753 = state == 5'h12 ? _GEN_2539 : pgbuf_div8_9; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2754 = state == 5'h12 ? _GEN_2540 : pgbuf_div8_10; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2755 = state == 5'h12 ? _GEN_2541 : pgbuf_div8_11; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2756 = state == 5'h12 ? _GEN_2542 : pgbuf_div8_12; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2757 = state == 5'h12 ? _GEN_2543 : pgbuf_div8_13; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2758 = state == 5'h12 ? _GEN_2544 : pgbuf_div8_14; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2759 = state == 5'h12 ? _GEN_2545 : pgbuf_div8_15; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2760 = state == 5'h12 ? _GEN_2546 : pgbuf_div8_16; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2761 = state == 5'h12 ? _GEN_2547 : pgbuf_div8_17; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2762 = state == 5'h12 ? _GEN_2548 : pgbuf_div8_18; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2763 = state == 5'h12 ? _GEN_2549 : pgbuf_div8_19; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2764 = state == 5'h12 ? _GEN_2550 : pgbuf_div8_20; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2765 = state == 5'h12 ? _GEN_2551 : pgbuf_div8_21; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2766 = state == 5'h12 ? _GEN_2552 : pgbuf_div8_22; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2767 = state == 5'h12 ? _GEN_2553 : pgbuf_div8_23; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2768 = state == 5'h12 ? _GEN_2554 : pgbuf_div8_24; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2769 = state == 5'h12 ? _GEN_2555 : pgbuf_div8_25; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2770 = state == 5'h12 ? _GEN_2556 : pgbuf_div8_26; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2771 = state == 5'h12 ? _GEN_2557 : pgbuf_div8_27; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2772 = state == 5'h12 ? _GEN_2558 : pgbuf_div8_28; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2773 = state == 5'h12 ? _GEN_2559 : pgbuf_div8_29; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2774 = state == 5'h12 ? _GEN_2560 : pgbuf_div8_30; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2775 = state == 5'h12 ? _GEN_2561 : pgbuf_div8_31; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2776 = state == 5'h12 ? _GEN_2562 : pgbuf_div8_32; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2777 = state == 5'h12 ? _GEN_2563 : pgbuf_div8_33; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2778 = state == 5'h12 ? _GEN_2564 : pgbuf_div8_34; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2779 = state == 5'h12 ? _GEN_2565 : pgbuf_div8_35; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2780 = state == 5'h12 ? _GEN_2566 : pgbuf_div8_36; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2781 = state == 5'h12 ? _GEN_2567 : pgbuf_div8_37; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2782 = state == 5'h12 ? _GEN_2568 : pgbuf_div8_38; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2783 = state == 5'h12 ? _GEN_2569 : pgbuf_div8_39; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2784 = state == 5'h12 ? _GEN_2570 : pgbuf_div8_40; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2785 = state == 5'h12 ? _GEN_2571 : pgbuf_div8_41; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2786 = state == 5'h12 ? _GEN_2572 : pgbuf_div8_42; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2787 = state == 5'h12 ? _GEN_2573 : pgbuf_div8_43; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2788 = state == 5'h12 ? _GEN_2574 : pgbuf_div8_44; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2789 = state == 5'h12 ? _GEN_2575 : pgbuf_div8_45; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2790 = state == 5'h12 ? _GEN_2576 : pgbuf_div8_46; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2791 = state == 5'h12 ? _GEN_2577 : pgbuf_div8_47; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2792 = state == 5'h12 ? _GEN_2578 : pgbuf_div8_48; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2793 = state == 5'h12 ? _GEN_2579 : pgbuf_div8_49; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2794 = state == 5'h12 ? _GEN_2580 : pgbuf_div8_50; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2795 = state == 5'h12 ? _GEN_2581 : pgbuf_div8_51; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2796 = state == 5'h12 ? _GEN_2582 : pgbuf_div8_52; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2797 = state == 5'h12 ? _GEN_2583 : pgbuf_div8_53; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2798 = state == 5'h12 ? _GEN_2584 : pgbuf_div8_54; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2799 = state == 5'h12 ? _GEN_2585 : pgbuf_div8_55; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2800 = state == 5'h12 ? _GEN_2586 : pgbuf_div8_56; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2801 = state == 5'h12 ? _GEN_2587 : pgbuf_div8_57; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2802 = state == 5'h12 ? _GEN_2588 : pgbuf_div8_58; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2803 = state == 5'h12 ? _GEN_2589 : pgbuf_div8_59; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2804 = state == 5'h12 ? _GEN_2590 : pgbuf_div8_60; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2805 = state == 5'h12 ? _GEN_2591 : pgbuf_div8_61; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2806 = state == 5'h12 ? _GEN_2592 : pgbuf_div8_62; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [63:0] _GEN_2807 = state == 5'h12 ? _GEN_2593 : pgbuf_div8_63; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29 586:32]
  wire [11:0] _GEN_2808 = state == 5'h12 ? _GEN_2655 : pgbuf_cpu_pos; // @[src/main/scala/nulctrl/NulCtrlMP.scala 584:32 586:32]
  wire [4:0] _GEN_2809 = state == 5'h12 ? _GEN_2654 : _GEN_923; // @[src/main/scala/nulctrl/NulCtrlMP.scala 586:32]
  wire [11:0] _GEN_2810 = state == 5'h12 ? _GEN_2724 : pgbuf_uart_pos; // @[src/main/scala/nulctrl/NulCtrlMP.scala 586:32 583:33]
  reg [3:0] wt_byte_cnt; // @[src/main/scala/nulctrl/NulCtrlMP.scala 640:30]
  reg [7:0] wt_byte_buf_0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 641:30]
  reg [7:0] wt_byte_buf_1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 641:30]
  reg [7:0] wt_byte_buf_2; // @[src/main/scala/nulctrl/NulCtrlMP.scala 641:30]
  reg [7:0] wt_byte_buf_3; // @[src/main/scala/nulctrl/NulCtrlMP.scala 641:30]
  reg [7:0] wt_byte_buf_4; // @[src/main/scala/nulctrl/NulCtrlMP.scala 641:30]
  reg [7:0] wt_byte_buf_5; // @[src/main/scala/nulctrl/NulCtrlMP.scala 641:30]
  reg [7:0] wt_byte_buf_6; // @[src/main/scala/nulctrl/NulCtrlMP.scala 641:30]
  wire  _T_349 = pgbuf_uart_pos != 12'h200; // @[src/main/scala/nulctrl/NulCtrlMP.scala 644:29]
  wire  _GEN_2811 = pgbuf_uart_pos != 12'h200 | _GEN_86; // @[src/main/scala/nulctrl/NulCtrlMP.scala 644:40 645:25]
  wire [63:0] _pgbuf_div8_T = {io_rx_bits,wt_byte_buf_6,wt_byte_buf_5,wt_byte_buf_4,wt_byte_buf_3,wt_byte_buf_2,
    wt_byte_buf_1,wt_byte_buf_0}; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:55]
  wire [63:0] _GEN_2820 = 6'h0 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2744; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2821 = 6'h1 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2745; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2822 = 6'h2 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2746; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2823 = 6'h3 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2747; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2824 = 6'h4 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2748; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2825 = 6'h5 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2749; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2826 = 6'h6 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2750; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2827 = 6'h7 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2751; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2828 = 6'h8 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2752; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2829 = 6'h9 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2753; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2830 = 6'ha == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2754; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2831 = 6'hb == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2755; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2832 = 6'hc == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2756; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2833 = 6'hd == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2757; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2834 = 6'he == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2758; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2835 = 6'hf == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2759; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2836 = 6'h10 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2760; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2837 = 6'h11 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2761; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2838 = 6'h12 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2762; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2839 = 6'h13 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2763; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2840 = 6'h14 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2764; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2841 = 6'h15 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2765; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2842 = 6'h16 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2766; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2843 = 6'h17 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2767; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2844 = 6'h18 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2768; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2845 = 6'h19 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2769; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2846 = 6'h1a == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2770; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2847 = 6'h1b == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2771; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2848 = 6'h1c == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2772; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2849 = 6'h1d == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2773; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2850 = 6'h1e == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2774; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2851 = 6'h1f == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2775; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2852 = 6'h20 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2776; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2853 = 6'h21 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2777; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2854 = 6'h22 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2778; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2855 = 6'h23 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2779; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2856 = 6'h24 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2780; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2857 = 6'h25 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2781; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2858 = 6'h26 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2782; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2859 = 6'h27 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2783; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2860 = 6'h28 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2784; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2861 = 6'h29 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2785; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2862 = 6'h2a == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2786; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2863 = 6'h2b == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2787; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2864 = 6'h2c == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2788; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2865 = 6'h2d == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2789; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2866 = 6'h2e == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2790; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2867 = 6'h2f == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2791; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2868 = 6'h30 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2792; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2869 = 6'h31 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2793; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2870 = 6'h32 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2794; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2871 = 6'h33 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2795; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2872 = 6'h34 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2796; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2873 = 6'h35 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2797; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2874 = 6'h36 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2798; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2875 = 6'h37 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2799; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2876 = 6'h38 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2800; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2877 = 6'h39 == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2801; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2878 = 6'h3a == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2802; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2879 = 6'h3b == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2803; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2880 = 6'h3c == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2804; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2881 = 6'h3d == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2805; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2882 = 6'h3e == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2806; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [63:0] _GEN_2883 = 6'h3f == pgbuf_uart_pos[8:3] ? _pgbuf_div8_T : _GEN_2807; // @[src/main/scala/nulctrl/NulCtrlMP.scala 651:{49,49}]
  wire [11:0] _pgbuf_uart_pos_T_3 = pgbuf_uart_pos + 12'h8; // @[src/main/scala/nulctrl/NulCtrlMP.scala 652:50]
  wire [3:0] _wt_byte_cnt_T_1 = wt_byte_cnt + 4'h1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 654:44]
  wire [3:0] _GEN_2884 = wt_byte_cnt == 4'h7 ? 4'h0 : _wt_byte_cnt_T_1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39 650:29 654:29]
  wire [11:0] _GEN_2949 = wt_byte_cnt == 4'h7 ? _pgbuf_uart_pos_T_3 : _GEN_2810; // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39 652:32]
  wire [42:0] _GEN_3024 = _T_80 ? _cnt_T : _GEN_2727; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [4:0] _GEN_3027 = cnt[0] ? 5'h5 : _GEN_2726; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_3028 = cnt[0] ? _GEN_3024 : _GEN_2727; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [42:0] _GEN_3030 = _T_80 ? _cnt_T : _GEN_3028; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [4:0] _GEN_3033 = cnt[1] ? 5'h6 : _GEN_3027; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_3034 = cnt[1] ? _GEN_3030 : _GEN_3028; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [42:0] _GEN_3036 = _T_80 ? _cnt_T : _GEN_3034; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [4:0] _GEN_3039 = cnt[2] ? 5'h7 : _GEN_3033; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_3040 = cnt[2] ? _GEN_3036 : _GEN_3034; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [42:0] _GEN_3042 = _T_80 ? _cnt_T : _GEN_3040; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [4:0] _GEN_3045 = cnt[3] ? 5'h8 : _GEN_3039; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_3046 = cnt[3] ? _GEN_3042 : _GEN_3040; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [42:0] _GEN_3048 = _T_80 ? _cnt_T : _GEN_3046; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [4:0] _GEN_3051 = cnt[4] ? 5'h9 : _GEN_3045; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_3052 = cnt[4] ? _GEN_3048 : _GEN_3046; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [42:0] _GEN_3054 = _T_80 ? _cnt_T : _GEN_3052; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [4:0] _GEN_3057 = cnt[5] ? 5'ha : _GEN_3051; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_3058 = cnt[5] ? _GEN_3054 : _GEN_3052; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [42:0] _GEN_3060 = _T_80 ? _cnt_T : _GEN_3058; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [4:0] _GEN_3063 = cnt[6] ? 5'hb : _GEN_3057; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_3064 = cnt[6] ? _GEN_3060 : _GEN_3058; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [42:0] _GEN_3066 = _T_80 ? _cnt_T : _GEN_3064; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire [4:0] _GEN_3069 = cnt[7] ? 5'hc : _GEN_3063; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_3070 = cnt[7] ? _GEN_3066 : _GEN_3064; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [42:0] _GEN_3072 = _T_80 ? _cnt_T : _GEN_3070; // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36 273:17]
  wire  _GEN_3074 = cnt[8] | (cnt[7] | (cnt[6] | (cnt[5] | (cnt[4] | (cnt[3] | (cnt[2] | (cnt[1] | (cnt[0] | _GEN_2725))
    )))))); // @[src/main/scala/nulctrl/NulCtrlMP.scala 270:27 327:32]
  wire [4:0] _GEN_3075 = cnt[8] ? 5'hd : _GEN_3069; // @[src/main/scala/nulctrl/NulCtrlMP.scala 271:28 327:32]
  wire [42:0] _GEN_3076 = cnt[8] ? _GEN_3072 : _GEN_3070; // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
  wire [42:0] _GEN_3078 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_3076; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire  _GEN_3079 = cnt[9] | _GEN_2739; // @[src/main/scala/nulctrl/NulCtrlMP.scala 659:22 288:27]
  wire [4:0] _GEN_3080 = cnt[9] ? 5'h5 : _GEN_3075; // @[src/main/scala/nulctrl/NulCtrlMP.scala 659:22 289:28]
  wire [63:0] _GEN_3081 = cnt[9] ? _T_258 : _GEN_2740; // @[src/main/scala/nulctrl/NulCtrlMP.scala 659:22 290:30]
  wire [42:0] _GEN_3082 = cnt[9] ? _GEN_3078 : _GEN_3076; // @[src/main/scala/nulctrl/NulCtrlMP.scala 659:22]
  wire [42:0] _GEN_3083 = pgbuf_uart_pos >= _pgbuf_cpu_pos_T_1 ? _cnt_T : _GEN_3082; // @[src/main/scala/nulctrl/NulCtrlMP.scala 661:58 662:21]
  wire [42:0] _GEN_3084 = cnt[10] ? _GEN_3083 : _GEN_3082; // @[src/main/scala/nulctrl/NulCtrlMP.scala 660:23]
  wire [63:0] _GEN_3086 = 6'h1 == _T_273[5:0] ? pgbuf_div8_1 : pgbuf_div8_0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3087 = 6'h2 == _T_273[5:0] ? pgbuf_div8_2 : _GEN_3086; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3088 = 6'h3 == _T_273[5:0] ? pgbuf_div8_3 : _GEN_3087; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3089 = 6'h4 == _T_273[5:0] ? pgbuf_div8_4 : _GEN_3088; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3090 = 6'h5 == _T_273[5:0] ? pgbuf_div8_5 : _GEN_3089; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3091 = 6'h6 == _T_273[5:0] ? pgbuf_div8_6 : _GEN_3090; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3092 = 6'h7 == _T_273[5:0] ? pgbuf_div8_7 : _GEN_3091; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3093 = 6'h8 == _T_273[5:0] ? pgbuf_div8_8 : _GEN_3092; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3094 = 6'h9 == _T_273[5:0] ? pgbuf_div8_9 : _GEN_3093; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3095 = 6'ha == _T_273[5:0] ? pgbuf_div8_10 : _GEN_3094; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3096 = 6'hb == _T_273[5:0] ? pgbuf_div8_11 : _GEN_3095; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3097 = 6'hc == _T_273[5:0] ? pgbuf_div8_12 : _GEN_3096; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3098 = 6'hd == _T_273[5:0] ? pgbuf_div8_13 : _GEN_3097; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3099 = 6'he == _T_273[5:0] ? pgbuf_div8_14 : _GEN_3098; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3100 = 6'hf == _T_273[5:0] ? pgbuf_div8_15 : _GEN_3099; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3101 = 6'h10 == _T_273[5:0] ? pgbuf_div8_16 : _GEN_3100; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3102 = 6'h11 == _T_273[5:0] ? pgbuf_div8_17 : _GEN_3101; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3103 = 6'h12 == _T_273[5:0] ? pgbuf_div8_18 : _GEN_3102; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3104 = 6'h13 == _T_273[5:0] ? pgbuf_div8_19 : _GEN_3103; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3105 = 6'h14 == _T_273[5:0] ? pgbuf_div8_20 : _GEN_3104; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3106 = 6'h15 == _T_273[5:0] ? pgbuf_div8_21 : _GEN_3105; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3107 = 6'h16 == _T_273[5:0] ? pgbuf_div8_22 : _GEN_3106; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3108 = 6'h17 == _T_273[5:0] ? pgbuf_div8_23 : _GEN_3107; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3109 = 6'h18 == _T_273[5:0] ? pgbuf_div8_24 : _GEN_3108; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3110 = 6'h19 == _T_273[5:0] ? pgbuf_div8_25 : _GEN_3109; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3111 = 6'h1a == _T_273[5:0] ? pgbuf_div8_26 : _GEN_3110; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3112 = 6'h1b == _T_273[5:0] ? pgbuf_div8_27 : _GEN_3111; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3113 = 6'h1c == _T_273[5:0] ? pgbuf_div8_28 : _GEN_3112; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3114 = 6'h1d == _T_273[5:0] ? pgbuf_div8_29 : _GEN_3113; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3115 = 6'h1e == _T_273[5:0] ? pgbuf_div8_30 : _GEN_3114; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3116 = 6'h1f == _T_273[5:0] ? pgbuf_div8_31 : _GEN_3115; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3117 = 6'h20 == _T_273[5:0] ? pgbuf_div8_32 : _GEN_3116; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3118 = 6'h21 == _T_273[5:0] ? pgbuf_div8_33 : _GEN_3117; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3119 = 6'h22 == _T_273[5:0] ? pgbuf_div8_34 : _GEN_3118; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3120 = 6'h23 == _T_273[5:0] ? pgbuf_div8_35 : _GEN_3119; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3121 = 6'h24 == _T_273[5:0] ? pgbuf_div8_36 : _GEN_3120; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3122 = 6'h25 == _T_273[5:0] ? pgbuf_div8_37 : _GEN_3121; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3123 = 6'h26 == _T_273[5:0] ? pgbuf_div8_38 : _GEN_3122; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3124 = 6'h27 == _T_273[5:0] ? pgbuf_div8_39 : _GEN_3123; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3125 = 6'h28 == _T_273[5:0] ? pgbuf_div8_40 : _GEN_3124; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3126 = 6'h29 == _T_273[5:0] ? pgbuf_div8_41 : _GEN_3125; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3127 = 6'h2a == _T_273[5:0] ? pgbuf_div8_42 : _GEN_3126; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3128 = 6'h2b == _T_273[5:0] ? pgbuf_div8_43 : _GEN_3127; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3129 = 6'h2c == _T_273[5:0] ? pgbuf_div8_44 : _GEN_3128; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3130 = 6'h2d == _T_273[5:0] ? pgbuf_div8_45 : _GEN_3129; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3131 = 6'h2e == _T_273[5:0] ? pgbuf_div8_46 : _GEN_3130; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3132 = 6'h2f == _T_273[5:0] ? pgbuf_div8_47 : _GEN_3131; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3133 = 6'h30 == _T_273[5:0] ? pgbuf_div8_48 : _GEN_3132; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3134 = 6'h31 == _T_273[5:0] ? pgbuf_div8_49 : _GEN_3133; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3135 = 6'h32 == _T_273[5:0] ? pgbuf_div8_50 : _GEN_3134; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3136 = 6'h33 == _T_273[5:0] ? pgbuf_div8_51 : _GEN_3135; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3137 = 6'h34 == _T_273[5:0] ? pgbuf_div8_52 : _GEN_3136; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3138 = 6'h35 == _T_273[5:0] ? pgbuf_div8_53 : _GEN_3137; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3139 = 6'h36 == _T_273[5:0] ? pgbuf_div8_54 : _GEN_3138; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3140 = 6'h37 == _T_273[5:0] ? pgbuf_div8_55 : _GEN_3139; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3141 = 6'h38 == _T_273[5:0] ? pgbuf_div8_56 : _GEN_3140; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3142 = 6'h39 == _T_273[5:0] ? pgbuf_div8_57 : _GEN_3141; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3143 = 6'h3a == _T_273[5:0] ? pgbuf_div8_58 : _GEN_3142; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3144 = 6'h3b == _T_273[5:0] ? pgbuf_div8_59 : _GEN_3143; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3145 = 6'h3c == _T_273[5:0] ? pgbuf_div8_60 : _GEN_3144; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3146 = 6'h3d == _T_273[5:0] ? pgbuf_div8_61 : _GEN_3145; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3147 = 6'h3e == _T_273[5:0] ? pgbuf_div8_62 : _GEN_3146; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3148 = 6'h3f == _T_273[5:0] ? pgbuf_div8_63 : _GEN_3147; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [42:0] _GEN_3149 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_3084; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_3151 = cnt[11] ? 5'h6 : _GEN_3080; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 666:29]
  wire [63:0] _GEN_3152 = cnt[11] ? _GEN_3148 : _GEN_3081; // @[src/main/scala/nulctrl/NulCtrlMP.scala 666:29 290:30]
  wire [42:0] _GEN_3153 = cnt[11] ? _GEN_3149 : _GEN_3084; // @[src/main/scala/nulctrl/NulCtrlMP.scala 666:29]
  wire [63:0] _GEN_3155 = 6'h1 == _T_280[5:0] ? pgbuf_div8_1 : pgbuf_div8_0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3156 = 6'h2 == _T_280[5:0] ? pgbuf_div8_2 : _GEN_3155; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3157 = 6'h3 == _T_280[5:0] ? pgbuf_div8_3 : _GEN_3156; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3158 = 6'h4 == _T_280[5:0] ? pgbuf_div8_4 : _GEN_3157; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3159 = 6'h5 == _T_280[5:0] ? pgbuf_div8_5 : _GEN_3158; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3160 = 6'h6 == _T_280[5:0] ? pgbuf_div8_6 : _GEN_3159; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3161 = 6'h7 == _T_280[5:0] ? pgbuf_div8_7 : _GEN_3160; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3162 = 6'h8 == _T_280[5:0] ? pgbuf_div8_8 : _GEN_3161; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3163 = 6'h9 == _T_280[5:0] ? pgbuf_div8_9 : _GEN_3162; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3164 = 6'ha == _T_280[5:0] ? pgbuf_div8_10 : _GEN_3163; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3165 = 6'hb == _T_280[5:0] ? pgbuf_div8_11 : _GEN_3164; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3166 = 6'hc == _T_280[5:0] ? pgbuf_div8_12 : _GEN_3165; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3167 = 6'hd == _T_280[5:0] ? pgbuf_div8_13 : _GEN_3166; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3168 = 6'he == _T_280[5:0] ? pgbuf_div8_14 : _GEN_3167; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3169 = 6'hf == _T_280[5:0] ? pgbuf_div8_15 : _GEN_3168; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3170 = 6'h10 == _T_280[5:0] ? pgbuf_div8_16 : _GEN_3169; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3171 = 6'h11 == _T_280[5:0] ? pgbuf_div8_17 : _GEN_3170; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3172 = 6'h12 == _T_280[5:0] ? pgbuf_div8_18 : _GEN_3171; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3173 = 6'h13 == _T_280[5:0] ? pgbuf_div8_19 : _GEN_3172; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3174 = 6'h14 == _T_280[5:0] ? pgbuf_div8_20 : _GEN_3173; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3175 = 6'h15 == _T_280[5:0] ? pgbuf_div8_21 : _GEN_3174; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3176 = 6'h16 == _T_280[5:0] ? pgbuf_div8_22 : _GEN_3175; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3177 = 6'h17 == _T_280[5:0] ? pgbuf_div8_23 : _GEN_3176; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3178 = 6'h18 == _T_280[5:0] ? pgbuf_div8_24 : _GEN_3177; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3179 = 6'h19 == _T_280[5:0] ? pgbuf_div8_25 : _GEN_3178; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3180 = 6'h1a == _T_280[5:0] ? pgbuf_div8_26 : _GEN_3179; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3181 = 6'h1b == _T_280[5:0] ? pgbuf_div8_27 : _GEN_3180; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3182 = 6'h1c == _T_280[5:0] ? pgbuf_div8_28 : _GEN_3181; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3183 = 6'h1d == _T_280[5:0] ? pgbuf_div8_29 : _GEN_3182; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3184 = 6'h1e == _T_280[5:0] ? pgbuf_div8_30 : _GEN_3183; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3185 = 6'h1f == _T_280[5:0] ? pgbuf_div8_31 : _GEN_3184; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3186 = 6'h20 == _T_280[5:0] ? pgbuf_div8_32 : _GEN_3185; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3187 = 6'h21 == _T_280[5:0] ? pgbuf_div8_33 : _GEN_3186; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3188 = 6'h22 == _T_280[5:0] ? pgbuf_div8_34 : _GEN_3187; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3189 = 6'h23 == _T_280[5:0] ? pgbuf_div8_35 : _GEN_3188; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3190 = 6'h24 == _T_280[5:0] ? pgbuf_div8_36 : _GEN_3189; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3191 = 6'h25 == _T_280[5:0] ? pgbuf_div8_37 : _GEN_3190; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3192 = 6'h26 == _T_280[5:0] ? pgbuf_div8_38 : _GEN_3191; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3193 = 6'h27 == _T_280[5:0] ? pgbuf_div8_39 : _GEN_3192; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3194 = 6'h28 == _T_280[5:0] ? pgbuf_div8_40 : _GEN_3193; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3195 = 6'h29 == _T_280[5:0] ? pgbuf_div8_41 : _GEN_3194; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3196 = 6'h2a == _T_280[5:0] ? pgbuf_div8_42 : _GEN_3195; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3197 = 6'h2b == _T_280[5:0] ? pgbuf_div8_43 : _GEN_3196; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3198 = 6'h2c == _T_280[5:0] ? pgbuf_div8_44 : _GEN_3197; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3199 = 6'h2d == _T_280[5:0] ? pgbuf_div8_45 : _GEN_3198; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3200 = 6'h2e == _T_280[5:0] ? pgbuf_div8_46 : _GEN_3199; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3201 = 6'h2f == _T_280[5:0] ? pgbuf_div8_47 : _GEN_3200; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3202 = 6'h30 == _T_280[5:0] ? pgbuf_div8_48 : _GEN_3201; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3203 = 6'h31 == _T_280[5:0] ? pgbuf_div8_49 : _GEN_3202; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3204 = 6'h32 == _T_280[5:0] ? pgbuf_div8_50 : _GEN_3203; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3205 = 6'h33 == _T_280[5:0] ? pgbuf_div8_51 : _GEN_3204; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3206 = 6'h34 == _T_280[5:0] ? pgbuf_div8_52 : _GEN_3205; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3207 = 6'h35 == _T_280[5:0] ? pgbuf_div8_53 : _GEN_3206; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3208 = 6'h36 == _T_280[5:0] ? pgbuf_div8_54 : _GEN_3207; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3209 = 6'h37 == _T_280[5:0] ? pgbuf_div8_55 : _GEN_3208; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3210 = 6'h38 == _T_280[5:0] ? pgbuf_div8_56 : _GEN_3209; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3211 = 6'h39 == _T_280[5:0] ? pgbuf_div8_57 : _GEN_3210; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3212 = 6'h3a == _T_280[5:0] ? pgbuf_div8_58 : _GEN_3211; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3213 = 6'h3b == _T_280[5:0] ? pgbuf_div8_59 : _GEN_3212; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3214 = 6'h3c == _T_280[5:0] ? pgbuf_div8_60 : _GEN_3213; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3215 = 6'h3d == _T_280[5:0] ? pgbuf_div8_61 : _GEN_3214; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3216 = 6'h3e == _T_280[5:0] ? pgbuf_div8_62 : _GEN_3215; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3217 = 6'h3f == _T_280[5:0] ? pgbuf_div8_63 : _GEN_3216; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [42:0] _GEN_3218 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_3153; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_3220 = cnt[12] ? 5'h7 : _GEN_3151; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 666:29]
  wire [63:0] _GEN_3221 = cnt[12] ? _GEN_3217 : _GEN_3152; // @[src/main/scala/nulctrl/NulCtrlMP.scala 666:29 290:30]
  wire [42:0] _GEN_3222 = cnt[12] ? _GEN_3218 : _GEN_3153; // @[src/main/scala/nulctrl/NulCtrlMP.scala 666:29]
  wire [63:0] _GEN_3224 = 6'h1 == _T_286[5:0] ? pgbuf_div8_1 : pgbuf_div8_0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3225 = 6'h2 == _T_286[5:0] ? pgbuf_div8_2 : _GEN_3224; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3226 = 6'h3 == _T_286[5:0] ? pgbuf_div8_3 : _GEN_3225; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3227 = 6'h4 == _T_286[5:0] ? pgbuf_div8_4 : _GEN_3226; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3228 = 6'h5 == _T_286[5:0] ? pgbuf_div8_5 : _GEN_3227; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3229 = 6'h6 == _T_286[5:0] ? pgbuf_div8_6 : _GEN_3228; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3230 = 6'h7 == _T_286[5:0] ? pgbuf_div8_7 : _GEN_3229; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3231 = 6'h8 == _T_286[5:0] ? pgbuf_div8_8 : _GEN_3230; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3232 = 6'h9 == _T_286[5:0] ? pgbuf_div8_9 : _GEN_3231; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3233 = 6'ha == _T_286[5:0] ? pgbuf_div8_10 : _GEN_3232; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3234 = 6'hb == _T_286[5:0] ? pgbuf_div8_11 : _GEN_3233; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3235 = 6'hc == _T_286[5:0] ? pgbuf_div8_12 : _GEN_3234; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3236 = 6'hd == _T_286[5:0] ? pgbuf_div8_13 : _GEN_3235; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3237 = 6'he == _T_286[5:0] ? pgbuf_div8_14 : _GEN_3236; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3238 = 6'hf == _T_286[5:0] ? pgbuf_div8_15 : _GEN_3237; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3239 = 6'h10 == _T_286[5:0] ? pgbuf_div8_16 : _GEN_3238; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3240 = 6'h11 == _T_286[5:0] ? pgbuf_div8_17 : _GEN_3239; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3241 = 6'h12 == _T_286[5:0] ? pgbuf_div8_18 : _GEN_3240; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3242 = 6'h13 == _T_286[5:0] ? pgbuf_div8_19 : _GEN_3241; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3243 = 6'h14 == _T_286[5:0] ? pgbuf_div8_20 : _GEN_3242; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3244 = 6'h15 == _T_286[5:0] ? pgbuf_div8_21 : _GEN_3243; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3245 = 6'h16 == _T_286[5:0] ? pgbuf_div8_22 : _GEN_3244; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3246 = 6'h17 == _T_286[5:0] ? pgbuf_div8_23 : _GEN_3245; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3247 = 6'h18 == _T_286[5:0] ? pgbuf_div8_24 : _GEN_3246; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3248 = 6'h19 == _T_286[5:0] ? pgbuf_div8_25 : _GEN_3247; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3249 = 6'h1a == _T_286[5:0] ? pgbuf_div8_26 : _GEN_3248; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3250 = 6'h1b == _T_286[5:0] ? pgbuf_div8_27 : _GEN_3249; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3251 = 6'h1c == _T_286[5:0] ? pgbuf_div8_28 : _GEN_3250; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3252 = 6'h1d == _T_286[5:0] ? pgbuf_div8_29 : _GEN_3251; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3253 = 6'h1e == _T_286[5:0] ? pgbuf_div8_30 : _GEN_3252; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3254 = 6'h1f == _T_286[5:0] ? pgbuf_div8_31 : _GEN_3253; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3255 = 6'h20 == _T_286[5:0] ? pgbuf_div8_32 : _GEN_3254; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3256 = 6'h21 == _T_286[5:0] ? pgbuf_div8_33 : _GEN_3255; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3257 = 6'h22 == _T_286[5:0] ? pgbuf_div8_34 : _GEN_3256; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3258 = 6'h23 == _T_286[5:0] ? pgbuf_div8_35 : _GEN_3257; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3259 = 6'h24 == _T_286[5:0] ? pgbuf_div8_36 : _GEN_3258; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3260 = 6'h25 == _T_286[5:0] ? pgbuf_div8_37 : _GEN_3259; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3261 = 6'h26 == _T_286[5:0] ? pgbuf_div8_38 : _GEN_3260; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3262 = 6'h27 == _T_286[5:0] ? pgbuf_div8_39 : _GEN_3261; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3263 = 6'h28 == _T_286[5:0] ? pgbuf_div8_40 : _GEN_3262; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3264 = 6'h29 == _T_286[5:0] ? pgbuf_div8_41 : _GEN_3263; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3265 = 6'h2a == _T_286[5:0] ? pgbuf_div8_42 : _GEN_3264; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3266 = 6'h2b == _T_286[5:0] ? pgbuf_div8_43 : _GEN_3265; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3267 = 6'h2c == _T_286[5:0] ? pgbuf_div8_44 : _GEN_3266; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3268 = 6'h2d == _T_286[5:0] ? pgbuf_div8_45 : _GEN_3267; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3269 = 6'h2e == _T_286[5:0] ? pgbuf_div8_46 : _GEN_3268; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3270 = 6'h2f == _T_286[5:0] ? pgbuf_div8_47 : _GEN_3269; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3271 = 6'h30 == _T_286[5:0] ? pgbuf_div8_48 : _GEN_3270; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3272 = 6'h31 == _T_286[5:0] ? pgbuf_div8_49 : _GEN_3271; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3273 = 6'h32 == _T_286[5:0] ? pgbuf_div8_50 : _GEN_3272; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3274 = 6'h33 == _T_286[5:0] ? pgbuf_div8_51 : _GEN_3273; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3275 = 6'h34 == _T_286[5:0] ? pgbuf_div8_52 : _GEN_3274; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3276 = 6'h35 == _T_286[5:0] ? pgbuf_div8_53 : _GEN_3275; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3277 = 6'h36 == _T_286[5:0] ? pgbuf_div8_54 : _GEN_3276; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3278 = 6'h37 == _T_286[5:0] ? pgbuf_div8_55 : _GEN_3277; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3279 = 6'h38 == _T_286[5:0] ? pgbuf_div8_56 : _GEN_3278; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3280 = 6'h39 == _T_286[5:0] ? pgbuf_div8_57 : _GEN_3279; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3281 = 6'h3a == _T_286[5:0] ? pgbuf_div8_58 : _GEN_3280; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3282 = 6'h3b == _T_286[5:0] ? pgbuf_div8_59 : _GEN_3281; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3283 = 6'h3c == _T_286[5:0] ? pgbuf_div8_60 : _GEN_3282; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3284 = 6'h3d == _T_286[5:0] ? pgbuf_div8_61 : _GEN_3283; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3285 = 6'h3e == _T_286[5:0] ? pgbuf_div8_62 : _GEN_3284; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3286 = 6'h3f == _T_286[5:0] ? pgbuf_div8_63 : _GEN_3285; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [42:0] _GEN_3287 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_3222; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_3289 = cnt[13] ? 5'h8 : _GEN_3220; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 666:29]
  wire [63:0] _GEN_3290 = cnt[13] ? _GEN_3286 : _GEN_3221; // @[src/main/scala/nulctrl/NulCtrlMP.scala 666:29 290:30]
  wire [42:0] _GEN_3291 = cnt[13] ? _GEN_3287 : _GEN_3222; // @[src/main/scala/nulctrl/NulCtrlMP.scala 666:29]
  wire [63:0] _GEN_3293 = 6'h1 == _T_292[5:0] ? pgbuf_div8_1 : pgbuf_div8_0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3294 = 6'h2 == _T_292[5:0] ? pgbuf_div8_2 : _GEN_3293; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3295 = 6'h3 == _T_292[5:0] ? pgbuf_div8_3 : _GEN_3294; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3296 = 6'h4 == _T_292[5:0] ? pgbuf_div8_4 : _GEN_3295; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3297 = 6'h5 == _T_292[5:0] ? pgbuf_div8_5 : _GEN_3296; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3298 = 6'h6 == _T_292[5:0] ? pgbuf_div8_6 : _GEN_3297; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3299 = 6'h7 == _T_292[5:0] ? pgbuf_div8_7 : _GEN_3298; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3300 = 6'h8 == _T_292[5:0] ? pgbuf_div8_8 : _GEN_3299; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3301 = 6'h9 == _T_292[5:0] ? pgbuf_div8_9 : _GEN_3300; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3302 = 6'ha == _T_292[5:0] ? pgbuf_div8_10 : _GEN_3301; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3303 = 6'hb == _T_292[5:0] ? pgbuf_div8_11 : _GEN_3302; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3304 = 6'hc == _T_292[5:0] ? pgbuf_div8_12 : _GEN_3303; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3305 = 6'hd == _T_292[5:0] ? pgbuf_div8_13 : _GEN_3304; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3306 = 6'he == _T_292[5:0] ? pgbuf_div8_14 : _GEN_3305; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3307 = 6'hf == _T_292[5:0] ? pgbuf_div8_15 : _GEN_3306; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3308 = 6'h10 == _T_292[5:0] ? pgbuf_div8_16 : _GEN_3307; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3309 = 6'h11 == _T_292[5:0] ? pgbuf_div8_17 : _GEN_3308; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3310 = 6'h12 == _T_292[5:0] ? pgbuf_div8_18 : _GEN_3309; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3311 = 6'h13 == _T_292[5:0] ? pgbuf_div8_19 : _GEN_3310; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3312 = 6'h14 == _T_292[5:0] ? pgbuf_div8_20 : _GEN_3311; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3313 = 6'h15 == _T_292[5:0] ? pgbuf_div8_21 : _GEN_3312; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3314 = 6'h16 == _T_292[5:0] ? pgbuf_div8_22 : _GEN_3313; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3315 = 6'h17 == _T_292[5:0] ? pgbuf_div8_23 : _GEN_3314; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3316 = 6'h18 == _T_292[5:0] ? pgbuf_div8_24 : _GEN_3315; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3317 = 6'h19 == _T_292[5:0] ? pgbuf_div8_25 : _GEN_3316; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3318 = 6'h1a == _T_292[5:0] ? pgbuf_div8_26 : _GEN_3317; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3319 = 6'h1b == _T_292[5:0] ? pgbuf_div8_27 : _GEN_3318; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3320 = 6'h1c == _T_292[5:0] ? pgbuf_div8_28 : _GEN_3319; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3321 = 6'h1d == _T_292[5:0] ? pgbuf_div8_29 : _GEN_3320; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3322 = 6'h1e == _T_292[5:0] ? pgbuf_div8_30 : _GEN_3321; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3323 = 6'h1f == _T_292[5:0] ? pgbuf_div8_31 : _GEN_3322; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3324 = 6'h20 == _T_292[5:0] ? pgbuf_div8_32 : _GEN_3323; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3325 = 6'h21 == _T_292[5:0] ? pgbuf_div8_33 : _GEN_3324; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3326 = 6'h22 == _T_292[5:0] ? pgbuf_div8_34 : _GEN_3325; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3327 = 6'h23 == _T_292[5:0] ? pgbuf_div8_35 : _GEN_3326; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3328 = 6'h24 == _T_292[5:0] ? pgbuf_div8_36 : _GEN_3327; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3329 = 6'h25 == _T_292[5:0] ? pgbuf_div8_37 : _GEN_3328; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3330 = 6'h26 == _T_292[5:0] ? pgbuf_div8_38 : _GEN_3329; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3331 = 6'h27 == _T_292[5:0] ? pgbuf_div8_39 : _GEN_3330; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3332 = 6'h28 == _T_292[5:0] ? pgbuf_div8_40 : _GEN_3331; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3333 = 6'h29 == _T_292[5:0] ? pgbuf_div8_41 : _GEN_3332; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3334 = 6'h2a == _T_292[5:0] ? pgbuf_div8_42 : _GEN_3333; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3335 = 6'h2b == _T_292[5:0] ? pgbuf_div8_43 : _GEN_3334; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3336 = 6'h2c == _T_292[5:0] ? pgbuf_div8_44 : _GEN_3335; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3337 = 6'h2d == _T_292[5:0] ? pgbuf_div8_45 : _GEN_3336; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3338 = 6'h2e == _T_292[5:0] ? pgbuf_div8_46 : _GEN_3337; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3339 = 6'h2f == _T_292[5:0] ? pgbuf_div8_47 : _GEN_3338; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3340 = 6'h30 == _T_292[5:0] ? pgbuf_div8_48 : _GEN_3339; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3341 = 6'h31 == _T_292[5:0] ? pgbuf_div8_49 : _GEN_3340; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3342 = 6'h32 == _T_292[5:0] ? pgbuf_div8_50 : _GEN_3341; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3343 = 6'h33 == _T_292[5:0] ? pgbuf_div8_51 : _GEN_3342; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3344 = 6'h34 == _T_292[5:0] ? pgbuf_div8_52 : _GEN_3343; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3345 = 6'h35 == _T_292[5:0] ? pgbuf_div8_53 : _GEN_3344; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3346 = 6'h36 == _T_292[5:0] ? pgbuf_div8_54 : _GEN_3345; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3347 = 6'h37 == _T_292[5:0] ? pgbuf_div8_55 : _GEN_3346; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3348 = 6'h38 == _T_292[5:0] ? pgbuf_div8_56 : _GEN_3347; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3349 = 6'h39 == _T_292[5:0] ? pgbuf_div8_57 : _GEN_3348; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3350 = 6'h3a == _T_292[5:0] ? pgbuf_div8_58 : _GEN_3349; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3351 = 6'h3b == _T_292[5:0] ? pgbuf_div8_59 : _GEN_3350; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3352 = 6'h3c == _T_292[5:0] ? pgbuf_div8_60 : _GEN_3351; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3353 = 6'h3d == _T_292[5:0] ? pgbuf_div8_61 : _GEN_3352; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3354 = 6'h3e == _T_292[5:0] ? pgbuf_div8_62 : _GEN_3353; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3355 = 6'h3f == _T_292[5:0] ? pgbuf_div8_63 : _GEN_3354; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [42:0] _GEN_3356 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_3291; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_3358 = cnt[14] ? 5'h9 : _GEN_3289; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 666:29]
  wire [63:0] _GEN_3359 = cnt[14] ? _GEN_3355 : _GEN_3290; // @[src/main/scala/nulctrl/NulCtrlMP.scala 666:29 290:30]
  wire [42:0] _GEN_3360 = cnt[14] ? _GEN_3356 : _GEN_3291; // @[src/main/scala/nulctrl/NulCtrlMP.scala 666:29]
  wire [63:0] _GEN_3362 = 6'h1 == _T_298[5:0] ? pgbuf_div8_1 : pgbuf_div8_0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3363 = 6'h2 == _T_298[5:0] ? pgbuf_div8_2 : _GEN_3362; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3364 = 6'h3 == _T_298[5:0] ? pgbuf_div8_3 : _GEN_3363; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3365 = 6'h4 == _T_298[5:0] ? pgbuf_div8_4 : _GEN_3364; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3366 = 6'h5 == _T_298[5:0] ? pgbuf_div8_5 : _GEN_3365; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3367 = 6'h6 == _T_298[5:0] ? pgbuf_div8_6 : _GEN_3366; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3368 = 6'h7 == _T_298[5:0] ? pgbuf_div8_7 : _GEN_3367; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3369 = 6'h8 == _T_298[5:0] ? pgbuf_div8_8 : _GEN_3368; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3370 = 6'h9 == _T_298[5:0] ? pgbuf_div8_9 : _GEN_3369; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3371 = 6'ha == _T_298[5:0] ? pgbuf_div8_10 : _GEN_3370; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3372 = 6'hb == _T_298[5:0] ? pgbuf_div8_11 : _GEN_3371; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3373 = 6'hc == _T_298[5:0] ? pgbuf_div8_12 : _GEN_3372; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3374 = 6'hd == _T_298[5:0] ? pgbuf_div8_13 : _GEN_3373; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3375 = 6'he == _T_298[5:0] ? pgbuf_div8_14 : _GEN_3374; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3376 = 6'hf == _T_298[5:0] ? pgbuf_div8_15 : _GEN_3375; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3377 = 6'h10 == _T_298[5:0] ? pgbuf_div8_16 : _GEN_3376; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3378 = 6'h11 == _T_298[5:0] ? pgbuf_div8_17 : _GEN_3377; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3379 = 6'h12 == _T_298[5:0] ? pgbuf_div8_18 : _GEN_3378; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3380 = 6'h13 == _T_298[5:0] ? pgbuf_div8_19 : _GEN_3379; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3381 = 6'h14 == _T_298[5:0] ? pgbuf_div8_20 : _GEN_3380; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3382 = 6'h15 == _T_298[5:0] ? pgbuf_div8_21 : _GEN_3381; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3383 = 6'h16 == _T_298[5:0] ? pgbuf_div8_22 : _GEN_3382; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3384 = 6'h17 == _T_298[5:0] ? pgbuf_div8_23 : _GEN_3383; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3385 = 6'h18 == _T_298[5:0] ? pgbuf_div8_24 : _GEN_3384; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3386 = 6'h19 == _T_298[5:0] ? pgbuf_div8_25 : _GEN_3385; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3387 = 6'h1a == _T_298[5:0] ? pgbuf_div8_26 : _GEN_3386; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3388 = 6'h1b == _T_298[5:0] ? pgbuf_div8_27 : _GEN_3387; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3389 = 6'h1c == _T_298[5:0] ? pgbuf_div8_28 : _GEN_3388; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3390 = 6'h1d == _T_298[5:0] ? pgbuf_div8_29 : _GEN_3389; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3391 = 6'h1e == _T_298[5:0] ? pgbuf_div8_30 : _GEN_3390; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3392 = 6'h1f == _T_298[5:0] ? pgbuf_div8_31 : _GEN_3391; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3393 = 6'h20 == _T_298[5:0] ? pgbuf_div8_32 : _GEN_3392; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3394 = 6'h21 == _T_298[5:0] ? pgbuf_div8_33 : _GEN_3393; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3395 = 6'h22 == _T_298[5:0] ? pgbuf_div8_34 : _GEN_3394; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3396 = 6'h23 == _T_298[5:0] ? pgbuf_div8_35 : _GEN_3395; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3397 = 6'h24 == _T_298[5:0] ? pgbuf_div8_36 : _GEN_3396; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3398 = 6'h25 == _T_298[5:0] ? pgbuf_div8_37 : _GEN_3397; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3399 = 6'h26 == _T_298[5:0] ? pgbuf_div8_38 : _GEN_3398; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3400 = 6'h27 == _T_298[5:0] ? pgbuf_div8_39 : _GEN_3399; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3401 = 6'h28 == _T_298[5:0] ? pgbuf_div8_40 : _GEN_3400; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3402 = 6'h29 == _T_298[5:0] ? pgbuf_div8_41 : _GEN_3401; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3403 = 6'h2a == _T_298[5:0] ? pgbuf_div8_42 : _GEN_3402; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3404 = 6'h2b == _T_298[5:0] ? pgbuf_div8_43 : _GEN_3403; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3405 = 6'h2c == _T_298[5:0] ? pgbuf_div8_44 : _GEN_3404; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3406 = 6'h2d == _T_298[5:0] ? pgbuf_div8_45 : _GEN_3405; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3407 = 6'h2e == _T_298[5:0] ? pgbuf_div8_46 : _GEN_3406; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3408 = 6'h2f == _T_298[5:0] ? pgbuf_div8_47 : _GEN_3407; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3409 = 6'h30 == _T_298[5:0] ? pgbuf_div8_48 : _GEN_3408; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3410 = 6'h31 == _T_298[5:0] ? pgbuf_div8_49 : _GEN_3409; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3411 = 6'h32 == _T_298[5:0] ? pgbuf_div8_50 : _GEN_3410; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3412 = 6'h33 == _T_298[5:0] ? pgbuf_div8_51 : _GEN_3411; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3413 = 6'h34 == _T_298[5:0] ? pgbuf_div8_52 : _GEN_3412; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3414 = 6'h35 == _T_298[5:0] ? pgbuf_div8_53 : _GEN_3413; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3415 = 6'h36 == _T_298[5:0] ? pgbuf_div8_54 : _GEN_3414; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3416 = 6'h37 == _T_298[5:0] ? pgbuf_div8_55 : _GEN_3415; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3417 = 6'h38 == _T_298[5:0] ? pgbuf_div8_56 : _GEN_3416; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3418 = 6'h39 == _T_298[5:0] ? pgbuf_div8_57 : _GEN_3417; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3419 = 6'h3a == _T_298[5:0] ? pgbuf_div8_58 : _GEN_3418; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3420 = 6'h3b == _T_298[5:0] ? pgbuf_div8_59 : _GEN_3419; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3421 = 6'h3c == _T_298[5:0] ? pgbuf_div8_60 : _GEN_3420; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3422 = 6'h3d == _T_298[5:0] ? pgbuf_div8_61 : _GEN_3421; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3423 = 6'h3e == _T_298[5:0] ? pgbuf_div8_62 : _GEN_3422; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3424 = 6'h3f == _T_298[5:0] ? pgbuf_div8_63 : _GEN_3423; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [42:0] _GEN_3425 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_3360; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_3427 = cnt[15] ? 5'ha : _GEN_3358; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 666:29]
  wire [63:0] _GEN_3428 = cnt[15] ? _GEN_3424 : _GEN_3359; // @[src/main/scala/nulctrl/NulCtrlMP.scala 666:29 290:30]
  wire [42:0] _GEN_3429 = cnt[15] ? _GEN_3425 : _GEN_3360; // @[src/main/scala/nulctrl/NulCtrlMP.scala 666:29]
  wire [63:0] _GEN_3431 = 6'h1 == _T_304[5:0] ? pgbuf_div8_1 : pgbuf_div8_0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3432 = 6'h2 == _T_304[5:0] ? pgbuf_div8_2 : _GEN_3431; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3433 = 6'h3 == _T_304[5:0] ? pgbuf_div8_3 : _GEN_3432; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3434 = 6'h4 == _T_304[5:0] ? pgbuf_div8_4 : _GEN_3433; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3435 = 6'h5 == _T_304[5:0] ? pgbuf_div8_5 : _GEN_3434; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3436 = 6'h6 == _T_304[5:0] ? pgbuf_div8_6 : _GEN_3435; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3437 = 6'h7 == _T_304[5:0] ? pgbuf_div8_7 : _GEN_3436; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3438 = 6'h8 == _T_304[5:0] ? pgbuf_div8_8 : _GEN_3437; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3439 = 6'h9 == _T_304[5:0] ? pgbuf_div8_9 : _GEN_3438; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3440 = 6'ha == _T_304[5:0] ? pgbuf_div8_10 : _GEN_3439; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3441 = 6'hb == _T_304[5:0] ? pgbuf_div8_11 : _GEN_3440; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3442 = 6'hc == _T_304[5:0] ? pgbuf_div8_12 : _GEN_3441; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3443 = 6'hd == _T_304[5:0] ? pgbuf_div8_13 : _GEN_3442; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3444 = 6'he == _T_304[5:0] ? pgbuf_div8_14 : _GEN_3443; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3445 = 6'hf == _T_304[5:0] ? pgbuf_div8_15 : _GEN_3444; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3446 = 6'h10 == _T_304[5:0] ? pgbuf_div8_16 : _GEN_3445; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3447 = 6'h11 == _T_304[5:0] ? pgbuf_div8_17 : _GEN_3446; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3448 = 6'h12 == _T_304[5:0] ? pgbuf_div8_18 : _GEN_3447; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3449 = 6'h13 == _T_304[5:0] ? pgbuf_div8_19 : _GEN_3448; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3450 = 6'h14 == _T_304[5:0] ? pgbuf_div8_20 : _GEN_3449; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3451 = 6'h15 == _T_304[5:0] ? pgbuf_div8_21 : _GEN_3450; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3452 = 6'h16 == _T_304[5:0] ? pgbuf_div8_22 : _GEN_3451; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3453 = 6'h17 == _T_304[5:0] ? pgbuf_div8_23 : _GEN_3452; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3454 = 6'h18 == _T_304[5:0] ? pgbuf_div8_24 : _GEN_3453; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3455 = 6'h19 == _T_304[5:0] ? pgbuf_div8_25 : _GEN_3454; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3456 = 6'h1a == _T_304[5:0] ? pgbuf_div8_26 : _GEN_3455; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3457 = 6'h1b == _T_304[5:0] ? pgbuf_div8_27 : _GEN_3456; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3458 = 6'h1c == _T_304[5:0] ? pgbuf_div8_28 : _GEN_3457; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3459 = 6'h1d == _T_304[5:0] ? pgbuf_div8_29 : _GEN_3458; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3460 = 6'h1e == _T_304[5:0] ? pgbuf_div8_30 : _GEN_3459; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3461 = 6'h1f == _T_304[5:0] ? pgbuf_div8_31 : _GEN_3460; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3462 = 6'h20 == _T_304[5:0] ? pgbuf_div8_32 : _GEN_3461; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3463 = 6'h21 == _T_304[5:0] ? pgbuf_div8_33 : _GEN_3462; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3464 = 6'h22 == _T_304[5:0] ? pgbuf_div8_34 : _GEN_3463; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3465 = 6'h23 == _T_304[5:0] ? pgbuf_div8_35 : _GEN_3464; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3466 = 6'h24 == _T_304[5:0] ? pgbuf_div8_36 : _GEN_3465; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3467 = 6'h25 == _T_304[5:0] ? pgbuf_div8_37 : _GEN_3466; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3468 = 6'h26 == _T_304[5:0] ? pgbuf_div8_38 : _GEN_3467; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3469 = 6'h27 == _T_304[5:0] ? pgbuf_div8_39 : _GEN_3468; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3470 = 6'h28 == _T_304[5:0] ? pgbuf_div8_40 : _GEN_3469; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3471 = 6'h29 == _T_304[5:0] ? pgbuf_div8_41 : _GEN_3470; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3472 = 6'h2a == _T_304[5:0] ? pgbuf_div8_42 : _GEN_3471; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3473 = 6'h2b == _T_304[5:0] ? pgbuf_div8_43 : _GEN_3472; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3474 = 6'h2c == _T_304[5:0] ? pgbuf_div8_44 : _GEN_3473; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3475 = 6'h2d == _T_304[5:0] ? pgbuf_div8_45 : _GEN_3474; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3476 = 6'h2e == _T_304[5:0] ? pgbuf_div8_46 : _GEN_3475; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3477 = 6'h2f == _T_304[5:0] ? pgbuf_div8_47 : _GEN_3476; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3478 = 6'h30 == _T_304[5:0] ? pgbuf_div8_48 : _GEN_3477; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3479 = 6'h31 == _T_304[5:0] ? pgbuf_div8_49 : _GEN_3478; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3480 = 6'h32 == _T_304[5:0] ? pgbuf_div8_50 : _GEN_3479; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3481 = 6'h33 == _T_304[5:0] ? pgbuf_div8_51 : _GEN_3480; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3482 = 6'h34 == _T_304[5:0] ? pgbuf_div8_52 : _GEN_3481; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3483 = 6'h35 == _T_304[5:0] ? pgbuf_div8_53 : _GEN_3482; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3484 = 6'h36 == _T_304[5:0] ? pgbuf_div8_54 : _GEN_3483; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3485 = 6'h37 == _T_304[5:0] ? pgbuf_div8_55 : _GEN_3484; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3486 = 6'h38 == _T_304[5:0] ? pgbuf_div8_56 : _GEN_3485; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3487 = 6'h39 == _T_304[5:0] ? pgbuf_div8_57 : _GEN_3486; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3488 = 6'h3a == _T_304[5:0] ? pgbuf_div8_58 : _GEN_3487; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3489 = 6'h3b == _T_304[5:0] ? pgbuf_div8_59 : _GEN_3488; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3490 = 6'h3c == _T_304[5:0] ? pgbuf_div8_60 : _GEN_3489; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3491 = 6'h3d == _T_304[5:0] ? pgbuf_div8_61 : _GEN_3490; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3492 = 6'h3e == _T_304[5:0] ? pgbuf_div8_62 : _GEN_3491; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3493 = 6'h3f == _T_304[5:0] ? pgbuf_div8_63 : _GEN_3492; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [42:0] _GEN_3494 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_3429; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_3496 = cnt[16] ? 5'hb : _GEN_3427; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 666:29]
  wire [63:0] _GEN_3497 = cnt[16] ? _GEN_3493 : _GEN_3428; // @[src/main/scala/nulctrl/NulCtrlMP.scala 666:29 290:30]
  wire [42:0] _GEN_3498 = cnt[16] ? _GEN_3494 : _GEN_3429; // @[src/main/scala/nulctrl/NulCtrlMP.scala 666:29]
  wire [63:0] _GEN_3500 = 6'h1 == _T_310[5:0] ? pgbuf_div8_1 : pgbuf_div8_0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3501 = 6'h2 == _T_310[5:0] ? pgbuf_div8_2 : _GEN_3500; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3502 = 6'h3 == _T_310[5:0] ? pgbuf_div8_3 : _GEN_3501; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3503 = 6'h4 == _T_310[5:0] ? pgbuf_div8_4 : _GEN_3502; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3504 = 6'h5 == _T_310[5:0] ? pgbuf_div8_5 : _GEN_3503; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3505 = 6'h6 == _T_310[5:0] ? pgbuf_div8_6 : _GEN_3504; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3506 = 6'h7 == _T_310[5:0] ? pgbuf_div8_7 : _GEN_3505; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3507 = 6'h8 == _T_310[5:0] ? pgbuf_div8_8 : _GEN_3506; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3508 = 6'h9 == _T_310[5:0] ? pgbuf_div8_9 : _GEN_3507; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3509 = 6'ha == _T_310[5:0] ? pgbuf_div8_10 : _GEN_3508; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3510 = 6'hb == _T_310[5:0] ? pgbuf_div8_11 : _GEN_3509; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3511 = 6'hc == _T_310[5:0] ? pgbuf_div8_12 : _GEN_3510; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3512 = 6'hd == _T_310[5:0] ? pgbuf_div8_13 : _GEN_3511; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3513 = 6'he == _T_310[5:0] ? pgbuf_div8_14 : _GEN_3512; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3514 = 6'hf == _T_310[5:0] ? pgbuf_div8_15 : _GEN_3513; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3515 = 6'h10 == _T_310[5:0] ? pgbuf_div8_16 : _GEN_3514; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3516 = 6'h11 == _T_310[5:0] ? pgbuf_div8_17 : _GEN_3515; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3517 = 6'h12 == _T_310[5:0] ? pgbuf_div8_18 : _GEN_3516; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3518 = 6'h13 == _T_310[5:0] ? pgbuf_div8_19 : _GEN_3517; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3519 = 6'h14 == _T_310[5:0] ? pgbuf_div8_20 : _GEN_3518; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3520 = 6'h15 == _T_310[5:0] ? pgbuf_div8_21 : _GEN_3519; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3521 = 6'h16 == _T_310[5:0] ? pgbuf_div8_22 : _GEN_3520; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3522 = 6'h17 == _T_310[5:0] ? pgbuf_div8_23 : _GEN_3521; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3523 = 6'h18 == _T_310[5:0] ? pgbuf_div8_24 : _GEN_3522; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3524 = 6'h19 == _T_310[5:0] ? pgbuf_div8_25 : _GEN_3523; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3525 = 6'h1a == _T_310[5:0] ? pgbuf_div8_26 : _GEN_3524; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3526 = 6'h1b == _T_310[5:0] ? pgbuf_div8_27 : _GEN_3525; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3527 = 6'h1c == _T_310[5:0] ? pgbuf_div8_28 : _GEN_3526; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3528 = 6'h1d == _T_310[5:0] ? pgbuf_div8_29 : _GEN_3527; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3529 = 6'h1e == _T_310[5:0] ? pgbuf_div8_30 : _GEN_3528; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3530 = 6'h1f == _T_310[5:0] ? pgbuf_div8_31 : _GEN_3529; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3531 = 6'h20 == _T_310[5:0] ? pgbuf_div8_32 : _GEN_3530; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3532 = 6'h21 == _T_310[5:0] ? pgbuf_div8_33 : _GEN_3531; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3533 = 6'h22 == _T_310[5:0] ? pgbuf_div8_34 : _GEN_3532; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3534 = 6'h23 == _T_310[5:0] ? pgbuf_div8_35 : _GEN_3533; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3535 = 6'h24 == _T_310[5:0] ? pgbuf_div8_36 : _GEN_3534; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3536 = 6'h25 == _T_310[5:0] ? pgbuf_div8_37 : _GEN_3535; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3537 = 6'h26 == _T_310[5:0] ? pgbuf_div8_38 : _GEN_3536; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3538 = 6'h27 == _T_310[5:0] ? pgbuf_div8_39 : _GEN_3537; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3539 = 6'h28 == _T_310[5:0] ? pgbuf_div8_40 : _GEN_3538; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3540 = 6'h29 == _T_310[5:0] ? pgbuf_div8_41 : _GEN_3539; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3541 = 6'h2a == _T_310[5:0] ? pgbuf_div8_42 : _GEN_3540; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3542 = 6'h2b == _T_310[5:0] ? pgbuf_div8_43 : _GEN_3541; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3543 = 6'h2c == _T_310[5:0] ? pgbuf_div8_44 : _GEN_3542; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3544 = 6'h2d == _T_310[5:0] ? pgbuf_div8_45 : _GEN_3543; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3545 = 6'h2e == _T_310[5:0] ? pgbuf_div8_46 : _GEN_3544; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3546 = 6'h2f == _T_310[5:0] ? pgbuf_div8_47 : _GEN_3545; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3547 = 6'h30 == _T_310[5:0] ? pgbuf_div8_48 : _GEN_3546; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3548 = 6'h31 == _T_310[5:0] ? pgbuf_div8_49 : _GEN_3547; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3549 = 6'h32 == _T_310[5:0] ? pgbuf_div8_50 : _GEN_3548; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3550 = 6'h33 == _T_310[5:0] ? pgbuf_div8_51 : _GEN_3549; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3551 = 6'h34 == _T_310[5:0] ? pgbuf_div8_52 : _GEN_3550; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3552 = 6'h35 == _T_310[5:0] ? pgbuf_div8_53 : _GEN_3551; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3553 = 6'h36 == _T_310[5:0] ? pgbuf_div8_54 : _GEN_3552; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3554 = 6'h37 == _T_310[5:0] ? pgbuf_div8_55 : _GEN_3553; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3555 = 6'h38 == _T_310[5:0] ? pgbuf_div8_56 : _GEN_3554; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3556 = 6'h39 == _T_310[5:0] ? pgbuf_div8_57 : _GEN_3555; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3557 = 6'h3a == _T_310[5:0] ? pgbuf_div8_58 : _GEN_3556; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3558 = 6'h3b == _T_310[5:0] ? pgbuf_div8_59 : _GEN_3557; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3559 = 6'h3c == _T_310[5:0] ? pgbuf_div8_60 : _GEN_3558; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3560 = 6'h3d == _T_310[5:0] ? pgbuf_div8_61 : _GEN_3559; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3561 = 6'h3e == _T_310[5:0] ? pgbuf_div8_62 : _GEN_3560; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3562 = 6'h3f == _T_310[5:0] ? pgbuf_div8_63 : _GEN_3561; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [42:0] _GEN_3563 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_3498; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_3565 = cnt[17] ? 5'hc : _GEN_3496; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 666:29]
  wire [63:0] _GEN_3566 = cnt[17] ? _GEN_3562 : _GEN_3497; // @[src/main/scala/nulctrl/NulCtrlMP.scala 666:29 290:30]
  wire [42:0] _GEN_3567 = cnt[17] ? _GEN_3563 : _GEN_3498; // @[src/main/scala/nulctrl/NulCtrlMP.scala 666:29]
  wire [63:0] _GEN_3569 = 6'h1 == _T_316[5:0] ? pgbuf_div8_1 : pgbuf_div8_0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3570 = 6'h2 == _T_316[5:0] ? pgbuf_div8_2 : _GEN_3569; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3571 = 6'h3 == _T_316[5:0] ? pgbuf_div8_3 : _GEN_3570; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3572 = 6'h4 == _T_316[5:0] ? pgbuf_div8_4 : _GEN_3571; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3573 = 6'h5 == _T_316[5:0] ? pgbuf_div8_5 : _GEN_3572; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3574 = 6'h6 == _T_316[5:0] ? pgbuf_div8_6 : _GEN_3573; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3575 = 6'h7 == _T_316[5:0] ? pgbuf_div8_7 : _GEN_3574; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3576 = 6'h8 == _T_316[5:0] ? pgbuf_div8_8 : _GEN_3575; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3577 = 6'h9 == _T_316[5:0] ? pgbuf_div8_9 : _GEN_3576; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3578 = 6'ha == _T_316[5:0] ? pgbuf_div8_10 : _GEN_3577; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3579 = 6'hb == _T_316[5:0] ? pgbuf_div8_11 : _GEN_3578; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3580 = 6'hc == _T_316[5:0] ? pgbuf_div8_12 : _GEN_3579; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3581 = 6'hd == _T_316[5:0] ? pgbuf_div8_13 : _GEN_3580; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3582 = 6'he == _T_316[5:0] ? pgbuf_div8_14 : _GEN_3581; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3583 = 6'hf == _T_316[5:0] ? pgbuf_div8_15 : _GEN_3582; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3584 = 6'h10 == _T_316[5:0] ? pgbuf_div8_16 : _GEN_3583; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3585 = 6'h11 == _T_316[5:0] ? pgbuf_div8_17 : _GEN_3584; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3586 = 6'h12 == _T_316[5:0] ? pgbuf_div8_18 : _GEN_3585; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3587 = 6'h13 == _T_316[5:0] ? pgbuf_div8_19 : _GEN_3586; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3588 = 6'h14 == _T_316[5:0] ? pgbuf_div8_20 : _GEN_3587; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3589 = 6'h15 == _T_316[5:0] ? pgbuf_div8_21 : _GEN_3588; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3590 = 6'h16 == _T_316[5:0] ? pgbuf_div8_22 : _GEN_3589; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3591 = 6'h17 == _T_316[5:0] ? pgbuf_div8_23 : _GEN_3590; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3592 = 6'h18 == _T_316[5:0] ? pgbuf_div8_24 : _GEN_3591; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3593 = 6'h19 == _T_316[5:0] ? pgbuf_div8_25 : _GEN_3592; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3594 = 6'h1a == _T_316[5:0] ? pgbuf_div8_26 : _GEN_3593; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3595 = 6'h1b == _T_316[5:0] ? pgbuf_div8_27 : _GEN_3594; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3596 = 6'h1c == _T_316[5:0] ? pgbuf_div8_28 : _GEN_3595; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3597 = 6'h1d == _T_316[5:0] ? pgbuf_div8_29 : _GEN_3596; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3598 = 6'h1e == _T_316[5:0] ? pgbuf_div8_30 : _GEN_3597; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3599 = 6'h1f == _T_316[5:0] ? pgbuf_div8_31 : _GEN_3598; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3600 = 6'h20 == _T_316[5:0] ? pgbuf_div8_32 : _GEN_3599; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3601 = 6'h21 == _T_316[5:0] ? pgbuf_div8_33 : _GEN_3600; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3602 = 6'h22 == _T_316[5:0] ? pgbuf_div8_34 : _GEN_3601; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3603 = 6'h23 == _T_316[5:0] ? pgbuf_div8_35 : _GEN_3602; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3604 = 6'h24 == _T_316[5:0] ? pgbuf_div8_36 : _GEN_3603; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3605 = 6'h25 == _T_316[5:0] ? pgbuf_div8_37 : _GEN_3604; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3606 = 6'h26 == _T_316[5:0] ? pgbuf_div8_38 : _GEN_3605; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3607 = 6'h27 == _T_316[5:0] ? pgbuf_div8_39 : _GEN_3606; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3608 = 6'h28 == _T_316[5:0] ? pgbuf_div8_40 : _GEN_3607; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3609 = 6'h29 == _T_316[5:0] ? pgbuf_div8_41 : _GEN_3608; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3610 = 6'h2a == _T_316[5:0] ? pgbuf_div8_42 : _GEN_3609; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3611 = 6'h2b == _T_316[5:0] ? pgbuf_div8_43 : _GEN_3610; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3612 = 6'h2c == _T_316[5:0] ? pgbuf_div8_44 : _GEN_3611; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3613 = 6'h2d == _T_316[5:0] ? pgbuf_div8_45 : _GEN_3612; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3614 = 6'h2e == _T_316[5:0] ? pgbuf_div8_46 : _GEN_3613; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3615 = 6'h2f == _T_316[5:0] ? pgbuf_div8_47 : _GEN_3614; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3616 = 6'h30 == _T_316[5:0] ? pgbuf_div8_48 : _GEN_3615; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3617 = 6'h31 == _T_316[5:0] ? pgbuf_div8_49 : _GEN_3616; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3618 = 6'h32 == _T_316[5:0] ? pgbuf_div8_50 : _GEN_3617; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3619 = 6'h33 == _T_316[5:0] ? pgbuf_div8_51 : _GEN_3618; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3620 = 6'h34 == _T_316[5:0] ? pgbuf_div8_52 : _GEN_3619; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3621 = 6'h35 == _T_316[5:0] ? pgbuf_div8_53 : _GEN_3620; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3622 = 6'h36 == _T_316[5:0] ? pgbuf_div8_54 : _GEN_3621; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3623 = 6'h37 == _T_316[5:0] ? pgbuf_div8_55 : _GEN_3622; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3624 = 6'h38 == _T_316[5:0] ? pgbuf_div8_56 : _GEN_3623; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3625 = 6'h39 == _T_316[5:0] ? pgbuf_div8_57 : _GEN_3624; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3626 = 6'h3a == _T_316[5:0] ? pgbuf_div8_58 : _GEN_3625; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3627 = 6'h3b == _T_316[5:0] ? pgbuf_div8_59 : _GEN_3626; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3628 = 6'h3c == _T_316[5:0] ? pgbuf_div8_60 : _GEN_3627; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3629 = 6'h3d == _T_316[5:0] ? pgbuf_div8_61 : _GEN_3628; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3630 = 6'h3e == _T_316[5:0] ? pgbuf_div8_62 : _GEN_3629; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [63:0] _GEN_3631 = 6'h3f == _T_316[5:0] ? pgbuf_div8_63 : _GEN_3630; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:{30,30}]
  wire [42:0] _GEN_3632 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_3567; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire  _GEN_3633 = cnt[18] | (cnt[17] | (cnt[16] | (cnt[15] | (cnt[14] | (cnt[13] | (cnt[12] | (cnt[11] | _GEN_3079))))
    ))); // @[src/main/scala/nulctrl/NulCtrlMP.scala 288:27 666:29]
  wire [4:0] _GEN_3634 = cnt[18] ? 5'hd : _GEN_3565; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 666:29]
  wire [63:0] _GEN_3635 = cnt[18] ? _GEN_3631 : _GEN_3566; // @[src/main/scala/nulctrl/NulCtrlMP.scala 666:29 290:30]
  wire [42:0] _GEN_3636 = cnt[18] ? _GEN_3632 : _GEN_3567; // @[src/main/scala/nulctrl/NulCtrlMP.scala 666:29]
  wire [42:0] _GEN_3637 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_3636; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_3638 = cnt[19] | _GEN_2741; // @[src/main/scala/nulctrl/NulCtrlMP.scala 668:23 313:24]
  wire [31:0] _GEN_3639 = cnt[19] ? 32'h62b023 : _GEN_2742; // @[src/main/scala/nulctrl/NulCtrlMP.scala 668:23 314:28]
  wire [42:0] _GEN_3640 = cnt[19] ? _GEN_3637 : _GEN_3636; // @[src/main/scala/nulctrl/NulCtrlMP.scala 668:23]
  wire [42:0] _GEN_3641 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_3640; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_3642 = cnt[20] | _GEN_3638; // @[src/main/scala/nulctrl/NulCtrlMP.scala 669:23 313:24]
  wire [31:0] _GEN_3643 = cnt[20] ? 32'h72b423 : _GEN_3639; // @[src/main/scala/nulctrl/NulCtrlMP.scala 669:23 314:28]
  wire [42:0] _GEN_3644 = cnt[20] ? _GEN_3641 : _GEN_3640; // @[src/main/scala/nulctrl/NulCtrlMP.scala 669:23]
  wire [42:0] _GEN_3645 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_3644; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_3646 = cnt[21] | _GEN_3642; // @[src/main/scala/nulctrl/NulCtrlMP.scala 670:23 313:24]
  wire [31:0] _GEN_3647 = cnt[21] ? 32'h82b823 : _GEN_3643; // @[src/main/scala/nulctrl/NulCtrlMP.scala 670:23 314:28]
  wire [42:0] _GEN_3648 = cnt[21] ? _GEN_3645 : _GEN_3644; // @[src/main/scala/nulctrl/NulCtrlMP.scala 670:23]
  wire [42:0] _GEN_3649 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_3648; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_3650 = cnt[22] | _GEN_3646; // @[src/main/scala/nulctrl/NulCtrlMP.scala 671:23 313:24]
  wire [31:0] _GEN_3651 = cnt[22] ? 32'h92bc23 : _GEN_3647; // @[src/main/scala/nulctrl/NulCtrlMP.scala 671:23 314:28]
  wire [42:0] _GEN_3652 = cnt[22] ? _GEN_3649 : _GEN_3648; // @[src/main/scala/nulctrl/NulCtrlMP.scala 671:23]
  wire [42:0] _GEN_3653 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_3652; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_3654 = cnt[23] | _GEN_3650; // @[src/main/scala/nulctrl/NulCtrlMP.scala 672:23 313:24]
  wire [31:0] _GEN_3655 = cnt[23] ? 32'h2a2b023 : _GEN_3651; // @[src/main/scala/nulctrl/NulCtrlMP.scala 672:23 314:28]
  wire [42:0] _GEN_3656 = cnt[23] ? _GEN_3653 : _GEN_3652; // @[src/main/scala/nulctrl/NulCtrlMP.scala 672:23]
  wire [42:0] _GEN_3657 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_3656; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_3658 = cnt[24] | _GEN_3654; // @[src/main/scala/nulctrl/NulCtrlMP.scala 673:23 313:24]
  wire [31:0] _GEN_3659 = cnt[24] ? 32'h2b2b423 : _GEN_3655; // @[src/main/scala/nulctrl/NulCtrlMP.scala 673:23 314:28]
  wire [42:0] _GEN_3660 = cnt[24] ? _GEN_3657 : _GEN_3656; // @[src/main/scala/nulctrl/NulCtrlMP.scala 673:23]
  wire [42:0] _GEN_3661 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_3660; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_3662 = cnt[25] | _GEN_3658; // @[src/main/scala/nulctrl/NulCtrlMP.scala 674:23 313:24]
  wire [31:0] _GEN_3663 = cnt[25] ? 32'h2c2b823 : _GEN_3659; // @[src/main/scala/nulctrl/NulCtrlMP.scala 674:23 314:28]
  wire [42:0] _GEN_3664 = cnt[25] ? _GEN_3661 : _GEN_3660; // @[src/main/scala/nulctrl/NulCtrlMP.scala 674:23]
  wire [42:0] _GEN_3665 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_3664; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_3666 = cnt[26] | _GEN_3662; // @[src/main/scala/nulctrl/NulCtrlMP.scala 675:23 313:24]
  wire [31:0] _GEN_3667 = cnt[26] ? 32'h2d2bc23 : _GEN_3663; // @[src/main/scala/nulctrl/NulCtrlMP.scala 675:23 314:28]
  wire [42:0] _GEN_3668 = cnt[26] ? _GEN_3665 : _GEN_3664; // @[src/main/scala/nulctrl/NulCtrlMP.scala 675:23]
  wire [42:0] _GEN_3669 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_3668; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_3670 = cnt[27] | _GEN_3666; // @[src/main/scala/nulctrl/NulCtrlMP.scala 676:23 313:24]
  wire [31:0] _GEN_3671 = cnt[27] ? 32'h4028293 : _GEN_3667; // @[src/main/scala/nulctrl/NulCtrlMP.scala 676:23 314:28]
  wire [42:0] _GEN_3672 = cnt[27] ? _GEN_3669 : _GEN_3668; // @[src/main/scala/nulctrl/NulCtrlMP.scala 676:23]
  wire [42:0] _GEN_3673 = ~io_cpu_0_inst64_busy ? _cnt_T : _GEN_3672; // @[src/main/scala/nulctrl/NulCtrlMP.scala 321:36 322:17]
  wire  _GEN_3674 = cnt[28] | _GEN_2743; // @[src/main/scala/nulctrl/NulCtrlMP.scala 677:23 320:30]
  wire [42:0] _GEN_3675 = cnt[28] ? _GEN_3673 : _GEN_3672; // @[src/main/scala/nulctrl/NulCtrlMP.scala 677:23]
  wire [42:0] _GEN_3676 = _T_320 ? _cnt_T : 43'h400; // @[src/main/scala/nulctrl/NulCtrlMP.scala 679:43 680:21 682:21]
  wire [42:0] _GEN_3677 = cnt[29] ? _GEN_3676 : _GEN_3675; // @[src/main/scala/nulctrl/NulCtrlMP.scala 678:23]
  wire [42:0] _GEN_3679 = io_cpu_0_inst64_ready ? _cnt_T : _GEN_3677; // @[src/main/scala/nulctrl/NulCtrlMP.scala 315:36 316:17]
  wire  _GEN_3680 = cnt[30] | _GEN_3670; // @[src/main/scala/nulctrl/NulCtrlMP.scala 686:23 313:24]
  wire [31:0] _GEN_3681 = cnt[30] ? 32'h330000f : _GEN_3671; // @[src/main/scala/nulctrl/NulCtrlMP.scala 686:23 314:28]
  wire [42:0] _GEN_3682 = cnt[30] ? _GEN_3679 : _GEN_3677; // @[src/main/scala/nulctrl/NulCtrlMP.scala 686:23]
  wire [42:0] _GEN_3683 = ~io_cpu_0_inst64_busy ? _cnt_T : _GEN_3682; // @[src/main/scala/nulctrl/NulCtrlMP.scala 321:36 322:17]
  wire  _GEN_3684 = cnt[31] | _GEN_3674; // @[src/main/scala/nulctrl/NulCtrlMP.scala 687:23 320:30]
  wire [42:0] _GEN_3685 = cnt[31] ? _GEN_3683 : _GEN_3682; // @[src/main/scala/nulctrl/NulCtrlMP.scala 687:23]
  wire [42:0] _GEN_3686 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_3685; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_3688 = cnt[32] ? 5'h5 : _GEN_3634; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_3689 = cnt[32] ? regback_0 : _GEN_3635; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_3690 = cnt[32] ? _GEN_3686 : _GEN_3685; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_3691 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_3690; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_3693 = cnt[33] ? 5'h6 : _GEN_3688; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_3694 = cnt[33] ? regback_1 : _GEN_3689; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_3695 = cnt[33] ? _GEN_3691 : _GEN_3690; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_3696 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_3695; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_3698 = cnt[34] ? 5'h7 : _GEN_3693; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_3699 = cnt[34] ? regback_2 : _GEN_3694; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_3700 = cnt[34] ? _GEN_3696 : _GEN_3695; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_3701 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_3700; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_3703 = cnt[35] ? 5'h8 : _GEN_3698; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_3704 = cnt[35] ? regback_3 : _GEN_3699; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_3705 = cnt[35] ? _GEN_3701 : _GEN_3700; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_3706 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_3705; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_3708 = cnt[36] ? 5'h9 : _GEN_3703; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_3709 = cnt[36] ? regback_4 : _GEN_3704; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_3710 = cnt[36] ? _GEN_3706 : _GEN_3705; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_3711 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_3710; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_3713 = cnt[37] ? 5'ha : _GEN_3708; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_3714 = cnt[37] ? regback_5 : _GEN_3709; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_3715 = cnt[37] ? _GEN_3711 : _GEN_3710; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_3716 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_3715; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_3718 = cnt[38] ? 5'hb : _GEN_3713; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_3719 = cnt[38] ? regback_6 : _GEN_3714; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_3720 = cnt[38] ? _GEN_3716 : _GEN_3715; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_3721 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_3720; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire [4:0] _GEN_3723 = cnt[39] ? 5'hc : _GEN_3718; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_3724 = cnt[39] ? regback_7 : _GEN_3719; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_3725 = cnt[39] ? _GEN_3721 : _GEN_3720; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_3726 = ~io_cpu_0_regacc_busy ? _cnt_T : _GEN_3725; // @[src/main/scala/nulctrl/NulCtrlMP.scala 291:36 292:17]
  wire  _GEN_3727 = cnt[40] | (cnt[39] | (cnt[38] | (cnt[37] | (cnt[36] | (cnt[35] | (cnt[34] | (cnt[33] | (cnt[32] |
    _GEN_3633)))))))); // @[src/main/scala/nulctrl/NulCtrlMP.scala 288:27 332:32]
  wire [4:0] _GEN_3728 = cnt[40] ? 5'hd : _GEN_3723; // @[src/main/scala/nulctrl/NulCtrlMP.scala 289:28 332:32]
  wire [63:0] _GEN_3729 = cnt[40] ? regback_8 : _GEN_3724; // @[src/main/scala/nulctrl/NulCtrlMP.scala 290:30 332:32]
  wire [42:0] _GEN_3730 = cnt[40] ? _GEN_3726 : _GEN_3725; // @[src/main/scala/nulctrl/NulCtrlMP.scala 332:32]
  wire [42:0] _GEN_3731 = cnt[41] ? 43'h1 : _GEN_3730; // @[src/main/scala/nulctrl/NulCtrlMP.scala 689:23 690:17]
  wire [42:0] _GEN_3813 = state == 5'h14 ? _GEN_3731 : _GEN_2727; // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
  wire [42:0] _GEN_3832 = reset ? 43'h1 : _GEN_3813; // @[src/main/scala/nulctrl/NulCtrlMP.scala 264:{22,22}]
  assign io_cpu_0_ext_itr = state == 5'h4 & _GEN_237; // @[src/main/scala/nulctrl/NulCtrlMP.scala 179:33 33:21]
  assign io_cpu_0_stop_fetch = cpu_state == 2'h2 | cpu_state == 2'h1 | left_user; // @[src/main/scala/nulctrl/NulCtrlMP.scala 57:75]
  assign io_cpu_0_regacc_rd = state == 5'h14 ? _GEN_3074 : _GEN_2725; // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
  assign io_cpu_0_regacc_wt = state == 5'h14 ? _GEN_3727 : _GEN_2739; // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
  assign io_cpu_0_regacc_idx = state == 5'h14 ? _GEN_3728 : _GEN_2726; // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
  assign io_cpu_0_regacc_wdata = state == 5'h14 ? _GEN_3729 : _GEN_2740; // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
  assign io_cpu_0_inst64 = state == 5'h14 ? _GEN_3680 : _GEN_2741; // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
  assign io_cpu_0_inst64_raw = state == 5'h14 ? _GEN_3681 : _GEN_2742; // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
  assign io_cpu_0_inst64_nowait = state == 5'hb & cnt[14]; // @[src/main/scala/nulctrl/NulCtrlMP.scala 40:27 462:33]
  assign io_cpu_0_inst64_flush = state == 5'h14 ? _GEN_3684 : _GEN_2743; // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
  assign io_tx_valid = state == 5'h12 ? _GEN_2722 : _GEN_342; // @[src/main/scala/nulctrl/NulCtrlMP.scala 586:32]
  assign io_tx_bits = state == 5'h12 ? _GEN_2723 : _GEN_343; // @[src/main/scala/nulctrl/NulCtrlMP.scala 586:32]
  assign io_rx_ready = state == 5'h14 ? _GEN_2811 : _GEN_86; // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
  assign io_dbg_sta = {io_dbg_sta_hi,errno}; // @[src/main/scala/nulctrl/NulCtrlMP.scala 110:22]
  always @(posedge clock) begin
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 32:28]
      cpu_state <= 2'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 32:28]
    end else if (state == 5'hb) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 462:33]
      if (cnt[14]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 494:23]
        if (io_cpu_0_inst64_ready) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 497:40]
          cpu_state <= 2'h3; // @[src/main/scala/nulctrl/NulCtrlMP.scala 498:27]
        end else begin
          cpu_state <= _GEN_284;
        end
      end else begin
        cpu_state <= _GEN_284;
      end
    end else begin
      cpu_state <= _GEN_284;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 43:29]
      global_clk <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 43:29]
    end else begin
      global_clk <= _global_clk_T_1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 45:16]
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 44:27]
      user_clk <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 44:27]
    end else if (io_cpu_0_priv == 2'h0) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 46:32]
      user_clk <= _user_clk_T_1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 47:18]
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 50:32]
      event_pending <= 1'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 50:32]
    end else if (state == 5'h8 & event_pending) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 255:54]
      event_pending <= 1'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 257:23]
    end else begin
      event_pending <= _GEN_1;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 51:28]
      last_priv <= 2'h3; // @[src/main/scala/nulctrl/NulCtrlMP.scala 51:28]
    end else begin
      last_priv <= io_cpu_0_priv; // @[src/main/scala/nulctrl/NulCtrlMP.scala 51:28]
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 103:24]
      state <= 5'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 103:24]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (cnt[41]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 689:23]
        state <= 5'h5; // @[src/main/scala/nulctrl/NulCtrlMP.scala 691:19]
      end else begin
        state <= _GEN_2809;
      end
    end else begin
      state <= _GEN_2809;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 104:30]
      trans_bytes <= 10'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 104:30]
    end else if (state == 5'h6) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 241:36]
      if (io_tx_ready) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 244:27]
        if (_T_35) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 245:51]
          trans_bytes <= 10'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 247:29]
        end else begin
          trans_bytes <= _GEN_318;
        end
      end else begin
        trans_bytes <= _GEN_318;
      end
    end else begin
      trans_bytes <= _GEN_318;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 105:28]
      trans_pos <= 10'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 105:28]
    end else if (state == 5'h6) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 241:36]
      if (io_tx_ready) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 244:27]
        if (_T_34 == trans_bytes) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 169:51]
          trans_pos <= 10'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 170:27]
        end else begin
          trans_pos <= _T_34; // @[src/main/scala/nulctrl/NulCtrlMP.scala 174:27]
        end
      end else begin
        trans_pos <= _GEN_317;
      end
    end else begin
      trans_pos <= _GEN_317;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 107:24]
      errno <= 6'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 107:24]
    end else if (state == 5'h2) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 129:37]
      if (io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 131:27]
        if (!(rxop == 5'h1 | rxop == 5'h5 | rxop == 5'h7 | rxop == 5'h11)) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 139:109]
          errno <= _GEN_31;
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 112:25]
      opcode <= 5'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 112:25]
    end else if (state == 5'h2) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 129:37]
      if (io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 131:27]
        opcode <= rxop; // @[src/main/scala/nulctrl/NulCtrlMP.scala 134:20]
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 113:24]
      opoff <= 3'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 113:24]
    end else if (state == 5'h2) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 129:37]
      if (io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 131:27]
        opoff <= rxoff; // @[src/main/scala/nulctrl/NulCtrlMP.scala 135:19]
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
      oparg_2 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
    end else if (state == 5'h4) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 179:33]
      oparg_2 <= _GEN_89;
    end else if (_T_31 & io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 218:57]
      if (4'h2 == trans_pos[3:0]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
        oparg_2 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
      end else begin
        oparg_2 <= _GEN_89;
      end
    end else begin
      oparg_2 <= _GEN_89;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
      oparg_3 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
    end else if (state == 5'h4) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 179:33]
      oparg_3 <= _GEN_90;
    end else if (_T_31 & io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 218:57]
      if (4'h3 == trans_pos[3:0]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
        oparg_3 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
      end else begin
        oparg_3 <= _GEN_90;
      end
    end else begin
      oparg_3 <= _GEN_90;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
      oparg_4 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
    end else if (state == 5'h4) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 179:33]
      oparg_4 <= _GEN_91;
    end else if (_T_31 & io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 218:57]
      if (4'h4 == trans_pos[3:0]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
        oparg_4 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
      end else begin
        oparg_4 <= _GEN_91;
      end
    end else begin
      oparg_4 <= _GEN_91;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
      oparg_5 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
    end else if (state == 5'h4) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 179:33]
      oparg_5 <= _GEN_92;
    end else if (_T_31 & io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 218:57]
      if (4'h5 == trans_pos[3:0]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
        oparg_5 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
      end else begin
        oparg_5 <= _GEN_92;
      end
    end else begin
      oparg_5 <= _GEN_92;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
      oparg_6 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
    end else if (state == 5'h4) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 179:33]
      oparg_6 <= _GEN_93;
    end else if (_T_31 & io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 218:57]
      if (4'h6 == trans_pos[3:0]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
        oparg_6 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
      end else begin
        oparg_6 <= _GEN_93;
      end
    end else begin
      oparg_6 <= _GEN_93;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
      oparg_7 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
    end else if (state == 5'h4) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 179:33]
      oparg_7 <= _GEN_94;
    end else if (_T_31 & io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 218:57]
      if (4'h7 == trans_pos[3:0]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
        oparg_7 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
      end else begin
        oparg_7 <= _GEN_94;
      end
    end else begin
      oparg_7 <= _GEN_94;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
      oparg_8 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
    end else if (state == 5'h4) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 179:33]
      oparg_8 <= _GEN_95;
    end else if (_T_31 & io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 218:57]
      if (4'h8 == trans_pos[3:0]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
        oparg_8 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
      end else begin
        oparg_8 <= _GEN_95;
      end
    end else begin
      oparg_8 <= _GEN_95;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
      oparg_9 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
    end else if (state == 5'h4) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 179:33]
      oparg_9 <= _GEN_96;
    end else if (_T_31 & io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 218:57]
      if (4'h9 == trans_pos[3:0]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
        oparg_9 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
      end else begin
        oparg_9 <= _GEN_96;
      end
    end else begin
      oparg_9 <= _GEN_96;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
      oparg_10 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
    end else if (state == 5'h4) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 179:33]
      oparg_10 <= _GEN_97;
    end else if (_T_31 & io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 218:57]
      if (4'ha == trans_pos[3:0]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
        oparg_10 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
      end else begin
        oparg_10 <= _GEN_97;
      end
    end else begin
      oparg_10 <= _GEN_97;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
      oparg_11 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
    end else if (state == 5'h4) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 179:33]
      oparg_11 <= _GEN_98;
    end else if (_T_31 & io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 218:57]
      if (4'hb == trans_pos[3:0]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
        oparg_11 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
      end else begin
        oparg_11 <= _GEN_98;
      end
    end else begin
      oparg_11 <= _GEN_98;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
      oparg_12 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
    end else if (state == 5'h4) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 179:33]
      oparg_12 <= _GEN_99;
    end else if (_T_31 & io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 218:57]
      if (4'hc == trans_pos[3:0]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
        oparg_12 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
      end else begin
        oparg_12 <= _GEN_99;
      end
    end else begin
      oparg_12 <= _GEN_99;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
      oparg_13 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
    end else if (state == 5'h4) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 179:33]
      oparg_13 <= _GEN_100;
    end else if (_T_31 & io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 218:57]
      if (4'hd == trans_pos[3:0]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
        oparg_13 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
      end else begin
        oparg_13 <= _GEN_100;
      end
    end else begin
      oparg_13 <= _GEN_100;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
      oparg_14 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
    end else if (state == 5'h4) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 179:33]
      oparg_14 <= _GEN_101;
    end else if (_T_31 & io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 218:57]
      if (4'he == trans_pos[3:0]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
        oparg_14 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
      end else begin
        oparg_14 <= _GEN_101;
      end
    end else begin
      oparg_14 <= _GEN_101;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
      oparg_15 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 114:24]
    end else if (state == 5'h4) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 179:33]
      oparg_15 <= _GEN_102;
    end else if (_T_31 & io_rx_valid) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 218:57]
      if (4'hf == trans_pos[3:0]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
        oparg_15 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMP.scala 219:26]
      end else begin
        oparg_15 <= _GEN_102;
      end
    end else begin
      oparg_15 <= _GEN_102;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
      retarg_0 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
    end else if (state == 5'h10) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 511:33]
      if (cnt[6]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 517:22]
        if (_T_80) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 280:36]
          retarg_0 <= io_cpu_0_regacc_rdata[7:0]; // @[src/main/scala/nulctrl/NulCtrlMP.scala 283:33]
        end else begin
          retarg_0 <= _GEN_481;
        end
      end else begin
        retarg_0 <= _GEN_481;
      end
    end else begin
      retarg_0 <= _GEN_481;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
      retarg_1 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
    end else if (state == 5'h10) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 511:33]
      if (cnt[6]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 517:22]
        if (_T_80) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 280:36]
          retarg_1 <= io_cpu_0_regacc_rdata[15:8]; // @[src/main/scala/nulctrl/NulCtrlMP.scala 283:33]
        end else begin
          retarg_1 <= _GEN_591;
        end
      end else begin
        retarg_1 <= _GEN_591;
      end
    end else begin
      retarg_1 <= _GEN_591;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
      retarg_2 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
    end else if (state == 5'h10) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 511:33]
      if (cnt[6]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 517:22]
        if (_T_80) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 280:36]
          retarg_2 <= io_cpu_0_regacc_rdata[23:16]; // @[src/main/scala/nulctrl/NulCtrlMP.scala 283:33]
        end else begin
          retarg_2 <= _GEN_592;
        end
      end else begin
        retarg_2 <= _GEN_592;
      end
    end else begin
      retarg_2 <= _GEN_592;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
      retarg_3 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
    end else if (state == 5'h10) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 511:33]
      if (cnt[6]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 517:22]
        if (_T_80) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 280:36]
          retarg_3 <= io_cpu_0_regacc_rdata[31:24]; // @[src/main/scala/nulctrl/NulCtrlMP.scala 283:33]
        end else begin
          retarg_3 <= _GEN_593;
        end
      end else begin
        retarg_3 <= _GEN_593;
      end
    end else begin
      retarg_3 <= _GEN_593;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
      retarg_4 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
    end else if (state == 5'h10) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 511:33]
      if (cnt[6]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 517:22]
        if (_T_80) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 280:36]
          retarg_4 <= io_cpu_0_regacc_rdata[39:32]; // @[src/main/scala/nulctrl/NulCtrlMP.scala 283:33]
        end else begin
          retarg_4 <= _GEN_594;
        end
      end else begin
        retarg_4 <= _GEN_594;
      end
    end else begin
      retarg_4 <= _GEN_594;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
      retarg_5 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
    end else if (state == 5'h10) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 511:33]
      if (cnt[6]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 517:22]
        if (_T_80) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 280:36]
          retarg_5 <= io_cpu_0_regacc_rdata[47:40]; // @[src/main/scala/nulctrl/NulCtrlMP.scala 283:33]
        end else begin
          retarg_5 <= _GEN_595;
        end
      end else begin
        retarg_5 <= _GEN_595;
      end
    end else begin
      retarg_5 <= _GEN_595;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
      retarg_6 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
    end else if (state == 5'h10) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 511:33]
      if (cnt[6]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 517:22]
        if (_T_80) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 280:36]
          retarg_6 <= io_cpu_0_regacc_rdata[55:48]; // @[src/main/scala/nulctrl/NulCtrlMP.scala 283:33]
        end else begin
          retarg_6 <= _GEN_596;
        end
      end else begin
        retarg_6 <= _GEN_596;
      end
    end else begin
      retarg_6 <= _GEN_596;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
      retarg_7 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
    end else if (state == 5'h10) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 511:33]
      if (cnt[6]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 517:22]
        if (_T_80) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 280:36]
          retarg_7 <= io_cpu_0_regacc_rdata[63:56]; // @[src/main/scala/nulctrl/NulCtrlMP.scala 283:33]
        end else begin
          retarg_7 <= _GEN_597;
        end
      end else begin
        retarg_7 <= _GEN_597;
      end
    end else begin
      retarg_7 <= _GEN_597;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
      retarg_8 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
    end else if (state == 5'h9) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 445:32]
      if (cnt[9]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 453:22]
        if (_T_80) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 280:36]
          retarg_8 <= io_cpu_0_regacc_rdata[7:0]; // @[src/main/scala/nulctrl/NulCtrlMP.scala 283:33]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
      retarg_9 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
    end else if (state == 5'h9) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 445:32]
      if (cnt[9]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 453:22]
        if (_T_80) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 280:36]
          retarg_9 <= io_cpu_0_regacc_rdata[15:8]; // @[src/main/scala/nulctrl/NulCtrlMP.scala 283:33]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
      retarg_10 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
    end else if (state == 5'h9) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 445:32]
      if (cnt[9]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 453:22]
        if (_T_80) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 280:36]
          retarg_10 <= io_cpu_0_regacc_rdata[23:16]; // @[src/main/scala/nulctrl/NulCtrlMP.scala 283:33]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
      retarg_11 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
    end else if (state == 5'h9) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 445:32]
      if (cnt[9]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 453:22]
        if (_T_80) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 280:36]
          retarg_11 <= io_cpu_0_regacc_rdata[31:24]; // @[src/main/scala/nulctrl/NulCtrlMP.scala 283:33]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
      retarg_12 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
    end else if (state == 5'h9) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 445:32]
      if (cnt[9]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 453:22]
        if (_T_80) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 280:36]
          retarg_12 <= io_cpu_0_regacc_rdata[39:32]; // @[src/main/scala/nulctrl/NulCtrlMP.scala 283:33]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
      retarg_13 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 115:25]
    end else if (state == 5'h9) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 445:32]
      if (cnt[9]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 453:22]
        if (_T_80) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 280:36]
          retarg_13 <= io_cpu_0_regacc_rdata[47:40]; // @[src/main/scala/nulctrl/NulCtrlMP.scala 283:33]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 121:28]
      sleep_cnt <= 4'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 121:28]
    end else if (state == 5'h1f) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 122:33]
      sleep_cnt <= _sleep_cnt_T_1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 123:19]
    end
    cnt <= _GEN_3832[41:0]; // @[src/main/scala/nulctrl/NulCtrlMP.scala 264:{22,22}]
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
      regback_0 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (cnt[0]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
        if (_T_80) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
          regback_0 <= io_cpu_0_regacc_rdata; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:17]
        end else begin
          regback_0 <= _GEN_2728;
        end
      end else begin
        regback_0 <= _GEN_2728;
      end
    end else begin
      regback_0 <= _GEN_2728;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
      regback_1 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (cnt[1]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
        if (_T_80) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
          regback_1 <= io_cpu_0_regacc_rdata; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:17]
        end else begin
          regback_1 <= _GEN_2729;
        end
      end else begin
        regback_1 <= _GEN_2729;
      end
    end else begin
      regback_1 <= _GEN_2729;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
      regback_2 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (cnt[2]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
        if (_T_80) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
          regback_2 <= io_cpu_0_regacc_rdata; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:17]
        end else begin
          regback_2 <= _GEN_2730;
        end
      end else begin
        regback_2 <= _GEN_2730;
      end
    end else begin
      regback_2 <= _GEN_2730;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
      regback_3 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (cnt[3]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
        if (_T_80) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
          regback_3 <= io_cpu_0_regacc_rdata; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:17]
        end else begin
          regback_3 <= _GEN_2731;
        end
      end else begin
        regback_3 <= _GEN_2731;
      end
    end else begin
      regback_3 <= _GEN_2731;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
      regback_4 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (cnt[4]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
        if (_T_80) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
          regback_4 <= io_cpu_0_regacc_rdata; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:17]
        end else begin
          regback_4 <= _GEN_2732;
        end
      end else begin
        regback_4 <= _GEN_2732;
      end
    end else begin
      regback_4 <= _GEN_2732;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
      regback_5 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (cnt[5]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
        if (_T_80) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
          regback_5 <= io_cpu_0_regacc_rdata; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:17]
        end else begin
          regback_5 <= _GEN_2733;
        end
      end else begin
        regback_5 <= _GEN_2733;
      end
    end else begin
      regback_5 <= _GEN_2733;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
      regback_6 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (cnt[6]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
        if (_T_80) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
          regback_6 <= io_cpu_0_regacc_rdata; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:17]
        end else begin
          regback_6 <= _GEN_2734;
        end
      end else begin
        regback_6 <= _GEN_2734;
      end
    end else begin
      regback_6 <= _GEN_2734;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
      regback_7 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (cnt[7]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
        if (_T_80) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
          regback_7 <= io_cpu_0_regacc_rdata; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:17]
        end else begin
          regback_7 <= _GEN_2735;
        end
      end else begin
        regback_7 <= _GEN_2735;
      end
    end else begin
      regback_7 <= _GEN_2735;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
      regback_8 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 265:26]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (cnt[8]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 327:32]
        if (_T_80) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 272:36]
          regback_8 <= io_cpu_0_regacc_rdata; // @[src/main/scala/nulctrl/NulCtrlMP.scala 274:17]
        end else begin
          regback_8 <= _GEN_2736;
        end
      end else begin
        regback_8 <= _GEN_2736;
      end
    end else begin
      regback_8 <= _GEN_2736;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 546:30]
      pg_loop_cnt <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 546:30]
    end else if (state == 5'h13) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 549:34]
      if (cnt[14]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 563:23]
        if (pg_loop_cnt != 8'h3f) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 564:40]
          pg_loop_cnt <= _pg_loop_cnt_T_1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 566:29]
        end else begin
          pg_loop_cnt <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 569:29]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_0 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_0 <= _GEN_2820;
        end else begin
          pgbuf_div8_0 <= _GEN_2744;
        end
      end else begin
        pgbuf_div8_0 <= _GEN_2744;
      end
    end else begin
      pgbuf_div8_0 <= _GEN_2744;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_1 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_1 <= _GEN_2821;
        end else begin
          pgbuf_div8_1 <= _GEN_2745;
        end
      end else begin
        pgbuf_div8_1 <= _GEN_2745;
      end
    end else begin
      pgbuf_div8_1 <= _GEN_2745;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_2 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_2 <= _GEN_2822;
        end else begin
          pgbuf_div8_2 <= _GEN_2746;
        end
      end else begin
        pgbuf_div8_2 <= _GEN_2746;
      end
    end else begin
      pgbuf_div8_2 <= _GEN_2746;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_3 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_3 <= _GEN_2823;
        end else begin
          pgbuf_div8_3 <= _GEN_2747;
        end
      end else begin
        pgbuf_div8_3 <= _GEN_2747;
      end
    end else begin
      pgbuf_div8_3 <= _GEN_2747;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_4 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_4 <= _GEN_2824;
        end else begin
          pgbuf_div8_4 <= _GEN_2748;
        end
      end else begin
        pgbuf_div8_4 <= _GEN_2748;
      end
    end else begin
      pgbuf_div8_4 <= _GEN_2748;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_5 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_5 <= _GEN_2825;
        end else begin
          pgbuf_div8_5 <= _GEN_2749;
        end
      end else begin
        pgbuf_div8_5 <= _GEN_2749;
      end
    end else begin
      pgbuf_div8_5 <= _GEN_2749;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_6 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_6 <= _GEN_2826;
        end else begin
          pgbuf_div8_6 <= _GEN_2750;
        end
      end else begin
        pgbuf_div8_6 <= _GEN_2750;
      end
    end else begin
      pgbuf_div8_6 <= _GEN_2750;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_7 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_7 <= _GEN_2827;
        end else begin
          pgbuf_div8_7 <= _GEN_2751;
        end
      end else begin
        pgbuf_div8_7 <= _GEN_2751;
      end
    end else begin
      pgbuf_div8_7 <= _GEN_2751;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_8 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_8 <= _GEN_2828;
        end else begin
          pgbuf_div8_8 <= _GEN_2752;
        end
      end else begin
        pgbuf_div8_8 <= _GEN_2752;
      end
    end else begin
      pgbuf_div8_8 <= _GEN_2752;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_9 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_9 <= _GEN_2829;
        end else begin
          pgbuf_div8_9 <= _GEN_2753;
        end
      end else begin
        pgbuf_div8_9 <= _GEN_2753;
      end
    end else begin
      pgbuf_div8_9 <= _GEN_2753;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_10 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_10 <= _GEN_2830;
        end else begin
          pgbuf_div8_10 <= _GEN_2754;
        end
      end else begin
        pgbuf_div8_10 <= _GEN_2754;
      end
    end else begin
      pgbuf_div8_10 <= _GEN_2754;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_11 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_11 <= _GEN_2831;
        end else begin
          pgbuf_div8_11 <= _GEN_2755;
        end
      end else begin
        pgbuf_div8_11 <= _GEN_2755;
      end
    end else begin
      pgbuf_div8_11 <= _GEN_2755;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_12 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_12 <= _GEN_2832;
        end else begin
          pgbuf_div8_12 <= _GEN_2756;
        end
      end else begin
        pgbuf_div8_12 <= _GEN_2756;
      end
    end else begin
      pgbuf_div8_12 <= _GEN_2756;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_13 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_13 <= _GEN_2833;
        end else begin
          pgbuf_div8_13 <= _GEN_2757;
        end
      end else begin
        pgbuf_div8_13 <= _GEN_2757;
      end
    end else begin
      pgbuf_div8_13 <= _GEN_2757;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_14 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_14 <= _GEN_2834;
        end else begin
          pgbuf_div8_14 <= _GEN_2758;
        end
      end else begin
        pgbuf_div8_14 <= _GEN_2758;
      end
    end else begin
      pgbuf_div8_14 <= _GEN_2758;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_15 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_15 <= _GEN_2835;
        end else begin
          pgbuf_div8_15 <= _GEN_2759;
        end
      end else begin
        pgbuf_div8_15 <= _GEN_2759;
      end
    end else begin
      pgbuf_div8_15 <= _GEN_2759;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_16 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_16 <= _GEN_2836;
        end else begin
          pgbuf_div8_16 <= _GEN_2760;
        end
      end else begin
        pgbuf_div8_16 <= _GEN_2760;
      end
    end else begin
      pgbuf_div8_16 <= _GEN_2760;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_17 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_17 <= _GEN_2837;
        end else begin
          pgbuf_div8_17 <= _GEN_2761;
        end
      end else begin
        pgbuf_div8_17 <= _GEN_2761;
      end
    end else begin
      pgbuf_div8_17 <= _GEN_2761;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_18 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_18 <= _GEN_2838;
        end else begin
          pgbuf_div8_18 <= _GEN_2762;
        end
      end else begin
        pgbuf_div8_18 <= _GEN_2762;
      end
    end else begin
      pgbuf_div8_18 <= _GEN_2762;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_19 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_19 <= _GEN_2839;
        end else begin
          pgbuf_div8_19 <= _GEN_2763;
        end
      end else begin
        pgbuf_div8_19 <= _GEN_2763;
      end
    end else begin
      pgbuf_div8_19 <= _GEN_2763;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_20 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_20 <= _GEN_2840;
        end else begin
          pgbuf_div8_20 <= _GEN_2764;
        end
      end else begin
        pgbuf_div8_20 <= _GEN_2764;
      end
    end else begin
      pgbuf_div8_20 <= _GEN_2764;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_21 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_21 <= _GEN_2841;
        end else begin
          pgbuf_div8_21 <= _GEN_2765;
        end
      end else begin
        pgbuf_div8_21 <= _GEN_2765;
      end
    end else begin
      pgbuf_div8_21 <= _GEN_2765;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_22 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_22 <= _GEN_2842;
        end else begin
          pgbuf_div8_22 <= _GEN_2766;
        end
      end else begin
        pgbuf_div8_22 <= _GEN_2766;
      end
    end else begin
      pgbuf_div8_22 <= _GEN_2766;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_23 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_23 <= _GEN_2843;
        end else begin
          pgbuf_div8_23 <= _GEN_2767;
        end
      end else begin
        pgbuf_div8_23 <= _GEN_2767;
      end
    end else begin
      pgbuf_div8_23 <= _GEN_2767;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_24 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_24 <= _GEN_2844;
        end else begin
          pgbuf_div8_24 <= _GEN_2768;
        end
      end else begin
        pgbuf_div8_24 <= _GEN_2768;
      end
    end else begin
      pgbuf_div8_24 <= _GEN_2768;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_25 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_25 <= _GEN_2845;
        end else begin
          pgbuf_div8_25 <= _GEN_2769;
        end
      end else begin
        pgbuf_div8_25 <= _GEN_2769;
      end
    end else begin
      pgbuf_div8_25 <= _GEN_2769;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_26 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_26 <= _GEN_2846;
        end else begin
          pgbuf_div8_26 <= _GEN_2770;
        end
      end else begin
        pgbuf_div8_26 <= _GEN_2770;
      end
    end else begin
      pgbuf_div8_26 <= _GEN_2770;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_27 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_27 <= _GEN_2847;
        end else begin
          pgbuf_div8_27 <= _GEN_2771;
        end
      end else begin
        pgbuf_div8_27 <= _GEN_2771;
      end
    end else begin
      pgbuf_div8_27 <= _GEN_2771;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_28 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_28 <= _GEN_2848;
        end else begin
          pgbuf_div8_28 <= _GEN_2772;
        end
      end else begin
        pgbuf_div8_28 <= _GEN_2772;
      end
    end else begin
      pgbuf_div8_28 <= _GEN_2772;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_29 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_29 <= _GEN_2849;
        end else begin
          pgbuf_div8_29 <= _GEN_2773;
        end
      end else begin
        pgbuf_div8_29 <= _GEN_2773;
      end
    end else begin
      pgbuf_div8_29 <= _GEN_2773;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_30 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_30 <= _GEN_2850;
        end else begin
          pgbuf_div8_30 <= _GEN_2774;
        end
      end else begin
        pgbuf_div8_30 <= _GEN_2774;
      end
    end else begin
      pgbuf_div8_30 <= _GEN_2774;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_31 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_31 <= _GEN_2851;
        end else begin
          pgbuf_div8_31 <= _GEN_2775;
        end
      end else begin
        pgbuf_div8_31 <= _GEN_2775;
      end
    end else begin
      pgbuf_div8_31 <= _GEN_2775;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_32 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_32 <= _GEN_2852;
        end else begin
          pgbuf_div8_32 <= _GEN_2776;
        end
      end else begin
        pgbuf_div8_32 <= _GEN_2776;
      end
    end else begin
      pgbuf_div8_32 <= _GEN_2776;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_33 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_33 <= _GEN_2853;
        end else begin
          pgbuf_div8_33 <= _GEN_2777;
        end
      end else begin
        pgbuf_div8_33 <= _GEN_2777;
      end
    end else begin
      pgbuf_div8_33 <= _GEN_2777;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_34 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_34 <= _GEN_2854;
        end else begin
          pgbuf_div8_34 <= _GEN_2778;
        end
      end else begin
        pgbuf_div8_34 <= _GEN_2778;
      end
    end else begin
      pgbuf_div8_34 <= _GEN_2778;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_35 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_35 <= _GEN_2855;
        end else begin
          pgbuf_div8_35 <= _GEN_2779;
        end
      end else begin
        pgbuf_div8_35 <= _GEN_2779;
      end
    end else begin
      pgbuf_div8_35 <= _GEN_2779;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_36 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_36 <= _GEN_2856;
        end else begin
          pgbuf_div8_36 <= _GEN_2780;
        end
      end else begin
        pgbuf_div8_36 <= _GEN_2780;
      end
    end else begin
      pgbuf_div8_36 <= _GEN_2780;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_37 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_37 <= _GEN_2857;
        end else begin
          pgbuf_div8_37 <= _GEN_2781;
        end
      end else begin
        pgbuf_div8_37 <= _GEN_2781;
      end
    end else begin
      pgbuf_div8_37 <= _GEN_2781;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_38 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_38 <= _GEN_2858;
        end else begin
          pgbuf_div8_38 <= _GEN_2782;
        end
      end else begin
        pgbuf_div8_38 <= _GEN_2782;
      end
    end else begin
      pgbuf_div8_38 <= _GEN_2782;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_39 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_39 <= _GEN_2859;
        end else begin
          pgbuf_div8_39 <= _GEN_2783;
        end
      end else begin
        pgbuf_div8_39 <= _GEN_2783;
      end
    end else begin
      pgbuf_div8_39 <= _GEN_2783;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_40 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_40 <= _GEN_2860;
        end else begin
          pgbuf_div8_40 <= _GEN_2784;
        end
      end else begin
        pgbuf_div8_40 <= _GEN_2784;
      end
    end else begin
      pgbuf_div8_40 <= _GEN_2784;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_41 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_41 <= _GEN_2861;
        end else begin
          pgbuf_div8_41 <= _GEN_2785;
        end
      end else begin
        pgbuf_div8_41 <= _GEN_2785;
      end
    end else begin
      pgbuf_div8_41 <= _GEN_2785;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_42 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_42 <= _GEN_2862;
        end else begin
          pgbuf_div8_42 <= _GEN_2786;
        end
      end else begin
        pgbuf_div8_42 <= _GEN_2786;
      end
    end else begin
      pgbuf_div8_42 <= _GEN_2786;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_43 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_43 <= _GEN_2863;
        end else begin
          pgbuf_div8_43 <= _GEN_2787;
        end
      end else begin
        pgbuf_div8_43 <= _GEN_2787;
      end
    end else begin
      pgbuf_div8_43 <= _GEN_2787;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_44 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_44 <= _GEN_2864;
        end else begin
          pgbuf_div8_44 <= _GEN_2788;
        end
      end else begin
        pgbuf_div8_44 <= _GEN_2788;
      end
    end else begin
      pgbuf_div8_44 <= _GEN_2788;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_45 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_45 <= _GEN_2865;
        end else begin
          pgbuf_div8_45 <= _GEN_2789;
        end
      end else begin
        pgbuf_div8_45 <= _GEN_2789;
      end
    end else begin
      pgbuf_div8_45 <= _GEN_2789;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_46 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_46 <= _GEN_2866;
        end else begin
          pgbuf_div8_46 <= _GEN_2790;
        end
      end else begin
        pgbuf_div8_46 <= _GEN_2790;
      end
    end else begin
      pgbuf_div8_46 <= _GEN_2790;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_47 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_47 <= _GEN_2867;
        end else begin
          pgbuf_div8_47 <= _GEN_2791;
        end
      end else begin
        pgbuf_div8_47 <= _GEN_2791;
      end
    end else begin
      pgbuf_div8_47 <= _GEN_2791;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_48 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_48 <= _GEN_2868;
        end else begin
          pgbuf_div8_48 <= _GEN_2792;
        end
      end else begin
        pgbuf_div8_48 <= _GEN_2792;
      end
    end else begin
      pgbuf_div8_48 <= _GEN_2792;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_49 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_49 <= _GEN_2869;
        end else begin
          pgbuf_div8_49 <= _GEN_2793;
        end
      end else begin
        pgbuf_div8_49 <= _GEN_2793;
      end
    end else begin
      pgbuf_div8_49 <= _GEN_2793;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_50 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_50 <= _GEN_2870;
        end else begin
          pgbuf_div8_50 <= _GEN_2794;
        end
      end else begin
        pgbuf_div8_50 <= _GEN_2794;
      end
    end else begin
      pgbuf_div8_50 <= _GEN_2794;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_51 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_51 <= _GEN_2871;
        end else begin
          pgbuf_div8_51 <= _GEN_2795;
        end
      end else begin
        pgbuf_div8_51 <= _GEN_2795;
      end
    end else begin
      pgbuf_div8_51 <= _GEN_2795;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_52 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_52 <= _GEN_2872;
        end else begin
          pgbuf_div8_52 <= _GEN_2796;
        end
      end else begin
        pgbuf_div8_52 <= _GEN_2796;
      end
    end else begin
      pgbuf_div8_52 <= _GEN_2796;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_53 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_53 <= _GEN_2873;
        end else begin
          pgbuf_div8_53 <= _GEN_2797;
        end
      end else begin
        pgbuf_div8_53 <= _GEN_2797;
      end
    end else begin
      pgbuf_div8_53 <= _GEN_2797;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_54 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_54 <= _GEN_2874;
        end else begin
          pgbuf_div8_54 <= _GEN_2798;
        end
      end else begin
        pgbuf_div8_54 <= _GEN_2798;
      end
    end else begin
      pgbuf_div8_54 <= _GEN_2798;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_55 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_55 <= _GEN_2875;
        end else begin
          pgbuf_div8_55 <= _GEN_2799;
        end
      end else begin
        pgbuf_div8_55 <= _GEN_2799;
      end
    end else begin
      pgbuf_div8_55 <= _GEN_2799;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_56 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_56 <= _GEN_2876;
        end else begin
          pgbuf_div8_56 <= _GEN_2800;
        end
      end else begin
        pgbuf_div8_56 <= _GEN_2800;
      end
    end else begin
      pgbuf_div8_56 <= _GEN_2800;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_57 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_57 <= _GEN_2877;
        end else begin
          pgbuf_div8_57 <= _GEN_2801;
        end
      end else begin
        pgbuf_div8_57 <= _GEN_2801;
      end
    end else begin
      pgbuf_div8_57 <= _GEN_2801;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_58 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_58 <= _GEN_2878;
        end else begin
          pgbuf_div8_58 <= _GEN_2802;
        end
      end else begin
        pgbuf_div8_58 <= _GEN_2802;
      end
    end else begin
      pgbuf_div8_58 <= _GEN_2802;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_59 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_59 <= _GEN_2879;
        end else begin
          pgbuf_div8_59 <= _GEN_2803;
        end
      end else begin
        pgbuf_div8_59 <= _GEN_2803;
      end
    end else begin
      pgbuf_div8_59 <= _GEN_2803;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_60 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_60 <= _GEN_2880;
        end else begin
          pgbuf_div8_60 <= _GEN_2804;
        end
      end else begin
        pgbuf_div8_60 <= _GEN_2804;
      end
    end else begin
      pgbuf_div8_60 <= _GEN_2804;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_61 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_61 <= _GEN_2881;
        end else begin
          pgbuf_div8_61 <= _GEN_2805;
        end
      end else begin
        pgbuf_div8_61 <= _GEN_2805;
      end
    end else begin
      pgbuf_div8_61 <= _GEN_2805;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_62 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_62 <= _GEN_2882;
        end else begin
          pgbuf_div8_62 <= _GEN_2806;
        end
      end else begin
        pgbuf_div8_62 <= _GEN_2806;
      end
    end else begin
      pgbuf_div8_62 <= _GEN_2806;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
      pgbuf_div8_63 <= 64'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 582:29]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (wt_byte_cnt == 4'h7) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 649:39]
          pgbuf_div8_63 <= _GEN_2883;
        end else begin
          pgbuf_div8_63 <= _GEN_2807;
        end
      end else begin
        pgbuf_div8_63 <= _GEN_2807;
      end
    end else begin
      pgbuf_div8_63 <= _GEN_2807;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 583:33]
      pgbuf_uart_pos <= 12'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 583:33]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (cnt[41]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 689:23]
        pgbuf_uart_pos <= 12'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 693:28]
      end else if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        pgbuf_uart_pos <= _GEN_2949;
      end else begin
        pgbuf_uart_pos <= _GEN_2810;
      end
    end else begin
      pgbuf_uart_pos <= _GEN_2810;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 584:32]
      pgbuf_cpu_pos <= 12'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 584:32]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (cnt[41]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 689:23]
        pgbuf_cpu_pos <= 12'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 692:27]
      end else if (cnt[29]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 678:23]
        pgbuf_cpu_pos <= _pgbuf_cpu_pos_T_1; // @[src/main/scala/nulctrl/NulCtrlMP.scala 684:27]
      end else begin
        pgbuf_cpu_pos <= _GEN_2808;
      end
    end else begin
      pgbuf_cpu_pos <= _GEN_2808;
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 640:30]
      wt_byte_cnt <= 4'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 640:30]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (cnt[41]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 689:23]
        wt_byte_cnt <= 4'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 694:25]
      end else if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        wt_byte_cnt <= _GEN_2884;
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 641:30]
      wt_byte_buf_0 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 641:30]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (3'h0 == wt_byte_cnt[2:0]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 648:38]
          wt_byte_buf_0 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMP.scala 648:38]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 641:30]
      wt_byte_buf_1 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 641:30]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (3'h1 == wt_byte_cnt[2:0]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 648:38]
          wt_byte_buf_1 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMP.scala 648:38]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 641:30]
      wt_byte_buf_2 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 641:30]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (3'h2 == wt_byte_cnt[2:0]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 648:38]
          wt_byte_buf_2 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMP.scala 648:38]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 641:30]
      wt_byte_buf_3 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 641:30]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (3'h3 == wt_byte_cnt[2:0]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 648:38]
          wt_byte_buf_3 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMP.scala 648:38]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 641:30]
      wt_byte_buf_4 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 641:30]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (3'h4 == wt_byte_cnt[2:0]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 648:38]
          wt_byte_buf_4 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMP.scala 648:38]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 641:30]
      wt_byte_buf_5 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 641:30]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (3'h5 == wt_byte_cnt[2:0]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 648:38]
          wt_byte_buf_5 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMP.scala 648:38]
        end
      end
    end
    if (reset) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 641:30]
      wt_byte_buf_6 <= 8'h0; // @[src/main/scala/nulctrl/NulCtrlMP.scala 641:30]
    end else if (state == 5'h14) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 643:32]
      if (io_rx_valid & _T_349) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 647:55]
        if (3'h6 == wt_byte_cnt[2:0]) begin // @[src/main/scala/nulctrl/NulCtrlMP.scala 648:38]
          wt_byte_buf_6 <= io_rx_bits; // @[src/main/scala/nulctrl/NulCtrlMP.scala 648:38]
        end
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
  cpu_state = _RAND_0[1:0];
  _RAND_1 = {2{`RANDOM}};
  global_clk = _RAND_1[63:0];
  _RAND_2 = {2{`RANDOM}};
  user_clk = _RAND_2[63:0];
  _RAND_3 = {1{`RANDOM}};
  event_pending = _RAND_3[0:0];
  _RAND_4 = {1{`RANDOM}};
  last_priv = _RAND_4[1:0];
  _RAND_5 = {1{`RANDOM}};
  state = _RAND_5[4:0];
  _RAND_6 = {1{`RANDOM}};
  trans_bytes = _RAND_6[9:0];
  _RAND_7 = {1{`RANDOM}};
  trans_pos = _RAND_7[9:0];
  _RAND_8 = {1{`RANDOM}};
  errno = _RAND_8[5:0];
  _RAND_9 = {1{`RANDOM}};
  opcode = _RAND_9[4:0];
  _RAND_10 = {1{`RANDOM}};
  opoff = _RAND_10[2:0];
  _RAND_11 = {1{`RANDOM}};
  oparg_2 = _RAND_11[7:0];
  _RAND_12 = {1{`RANDOM}};
  oparg_3 = _RAND_12[7:0];
  _RAND_13 = {1{`RANDOM}};
  oparg_4 = _RAND_13[7:0];
  _RAND_14 = {1{`RANDOM}};
  oparg_5 = _RAND_14[7:0];
  _RAND_15 = {1{`RANDOM}};
  oparg_6 = _RAND_15[7:0];
  _RAND_16 = {1{`RANDOM}};
  oparg_7 = _RAND_16[7:0];
  _RAND_17 = {1{`RANDOM}};
  oparg_8 = _RAND_17[7:0];
  _RAND_18 = {1{`RANDOM}};
  oparg_9 = _RAND_18[7:0];
  _RAND_19 = {1{`RANDOM}};
  oparg_10 = _RAND_19[7:0];
  _RAND_20 = {1{`RANDOM}};
  oparg_11 = _RAND_20[7:0];
  _RAND_21 = {1{`RANDOM}};
  oparg_12 = _RAND_21[7:0];
  _RAND_22 = {1{`RANDOM}};
  oparg_13 = _RAND_22[7:0];
  _RAND_23 = {1{`RANDOM}};
  oparg_14 = _RAND_23[7:0];
  _RAND_24 = {1{`RANDOM}};
  oparg_15 = _RAND_24[7:0];
  _RAND_25 = {1{`RANDOM}};
  retarg_0 = _RAND_25[7:0];
  _RAND_26 = {1{`RANDOM}};
  retarg_1 = _RAND_26[7:0];
  _RAND_27 = {1{`RANDOM}};
  retarg_2 = _RAND_27[7:0];
  _RAND_28 = {1{`RANDOM}};
  retarg_3 = _RAND_28[7:0];
  _RAND_29 = {1{`RANDOM}};
  retarg_4 = _RAND_29[7:0];
  _RAND_30 = {1{`RANDOM}};
  retarg_5 = _RAND_30[7:0];
  _RAND_31 = {1{`RANDOM}};
  retarg_6 = _RAND_31[7:0];
  _RAND_32 = {1{`RANDOM}};
  retarg_7 = _RAND_32[7:0];
  _RAND_33 = {1{`RANDOM}};
  retarg_8 = _RAND_33[7:0];
  _RAND_34 = {1{`RANDOM}};
  retarg_9 = _RAND_34[7:0];
  _RAND_35 = {1{`RANDOM}};
  retarg_10 = _RAND_35[7:0];
  _RAND_36 = {1{`RANDOM}};
  retarg_11 = _RAND_36[7:0];
  _RAND_37 = {1{`RANDOM}};
  retarg_12 = _RAND_37[7:0];
  _RAND_38 = {1{`RANDOM}};
  retarg_13 = _RAND_38[7:0];
  _RAND_39 = {1{`RANDOM}};
  sleep_cnt = _RAND_39[3:0];
  _RAND_40 = {2{`RANDOM}};
  cnt = _RAND_40[41:0];
  _RAND_41 = {2{`RANDOM}};
  regback_0 = _RAND_41[63:0];
  _RAND_42 = {2{`RANDOM}};
  regback_1 = _RAND_42[63:0];
  _RAND_43 = {2{`RANDOM}};
  regback_2 = _RAND_43[63:0];
  _RAND_44 = {2{`RANDOM}};
  regback_3 = _RAND_44[63:0];
  _RAND_45 = {2{`RANDOM}};
  regback_4 = _RAND_45[63:0];
  _RAND_46 = {2{`RANDOM}};
  regback_5 = _RAND_46[63:0];
  _RAND_47 = {2{`RANDOM}};
  regback_6 = _RAND_47[63:0];
  _RAND_48 = {2{`RANDOM}};
  regback_7 = _RAND_48[63:0];
  _RAND_49 = {2{`RANDOM}};
  regback_8 = _RAND_49[63:0];
  _RAND_50 = {1{`RANDOM}};
  pg_loop_cnt = _RAND_50[7:0];
  _RAND_51 = {2{`RANDOM}};
  pgbuf_div8_0 = _RAND_51[63:0];
  _RAND_52 = {2{`RANDOM}};
  pgbuf_div8_1 = _RAND_52[63:0];
  _RAND_53 = {2{`RANDOM}};
  pgbuf_div8_2 = _RAND_53[63:0];
  _RAND_54 = {2{`RANDOM}};
  pgbuf_div8_3 = _RAND_54[63:0];
  _RAND_55 = {2{`RANDOM}};
  pgbuf_div8_4 = _RAND_55[63:0];
  _RAND_56 = {2{`RANDOM}};
  pgbuf_div8_5 = _RAND_56[63:0];
  _RAND_57 = {2{`RANDOM}};
  pgbuf_div8_6 = _RAND_57[63:0];
  _RAND_58 = {2{`RANDOM}};
  pgbuf_div8_7 = _RAND_58[63:0];
  _RAND_59 = {2{`RANDOM}};
  pgbuf_div8_8 = _RAND_59[63:0];
  _RAND_60 = {2{`RANDOM}};
  pgbuf_div8_9 = _RAND_60[63:0];
  _RAND_61 = {2{`RANDOM}};
  pgbuf_div8_10 = _RAND_61[63:0];
  _RAND_62 = {2{`RANDOM}};
  pgbuf_div8_11 = _RAND_62[63:0];
  _RAND_63 = {2{`RANDOM}};
  pgbuf_div8_12 = _RAND_63[63:0];
  _RAND_64 = {2{`RANDOM}};
  pgbuf_div8_13 = _RAND_64[63:0];
  _RAND_65 = {2{`RANDOM}};
  pgbuf_div8_14 = _RAND_65[63:0];
  _RAND_66 = {2{`RANDOM}};
  pgbuf_div8_15 = _RAND_66[63:0];
  _RAND_67 = {2{`RANDOM}};
  pgbuf_div8_16 = _RAND_67[63:0];
  _RAND_68 = {2{`RANDOM}};
  pgbuf_div8_17 = _RAND_68[63:0];
  _RAND_69 = {2{`RANDOM}};
  pgbuf_div8_18 = _RAND_69[63:0];
  _RAND_70 = {2{`RANDOM}};
  pgbuf_div8_19 = _RAND_70[63:0];
  _RAND_71 = {2{`RANDOM}};
  pgbuf_div8_20 = _RAND_71[63:0];
  _RAND_72 = {2{`RANDOM}};
  pgbuf_div8_21 = _RAND_72[63:0];
  _RAND_73 = {2{`RANDOM}};
  pgbuf_div8_22 = _RAND_73[63:0];
  _RAND_74 = {2{`RANDOM}};
  pgbuf_div8_23 = _RAND_74[63:0];
  _RAND_75 = {2{`RANDOM}};
  pgbuf_div8_24 = _RAND_75[63:0];
  _RAND_76 = {2{`RANDOM}};
  pgbuf_div8_25 = _RAND_76[63:0];
  _RAND_77 = {2{`RANDOM}};
  pgbuf_div8_26 = _RAND_77[63:0];
  _RAND_78 = {2{`RANDOM}};
  pgbuf_div8_27 = _RAND_78[63:0];
  _RAND_79 = {2{`RANDOM}};
  pgbuf_div8_28 = _RAND_79[63:0];
  _RAND_80 = {2{`RANDOM}};
  pgbuf_div8_29 = _RAND_80[63:0];
  _RAND_81 = {2{`RANDOM}};
  pgbuf_div8_30 = _RAND_81[63:0];
  _RAND_82 = {2{`RANDOM}};
  pgbuf_div8_31 = _RAND_82[63:0];
  _RAND_83 = {2{`RANDOM}};
  pgbuf_div8_32 = _RAND_83[63:0];
  _RAND_84 = {2{`RANDOM}};
  pgbuf_div8_33 = _RAND_84[63:0];
  _RAND_85 = {2{`RANDOM}};
  pgbuf_div8_34 = _RAND_85[63:0];
  _RAND_86 = {2{`RANDOM}};
  pgbuf_div8_35 = _RAND_86[63:0];
  _RAND_87 = {2{`RANDOM}};
  pgbuf_div8_36 = _RAND_87[63:0];
  _RAND_88 = {2{`RANDOM}};
  pgbuf_div8_37 = _RAND_88[63:0];
  _RAND_89 = {2{`RANDOM}};
  pgbuf_div8_38 = _RAND_89[63:0];
  _RAND_90 = {2{`RANDOM}};
  pgbuf_div8_39 = _RAND_90[63:0];
  _RAND_91 = {2{`RANDOM}};
  pgbuf_div8_40 = _RAND_91[63:0];
  _RAND_92 = {2{`RANDOM}};
  pgbuf_div8_41 = _RAND_92[63:0];
  _RAND_93 = {2{`RANDOM}};
  pgbuf_div8_42 = _RAND_93[63:0];
  _RAND_94 = {2{`RANDOM}};
  pgbuf_div8_43 = _RAND_94[63:0];
  _RAND_95 = {2{`RANDOM}};
  pgbuf_div8_44 = _RAND_95[63:0];
  _RAND_96 = {2{`RANDOM}};
  pgbuf_div8_45 = _RAND_96[63:0];
  _RAND_97 = {2{`RANDOM}};
  pgbuf_div8_46 = _RAND_97[63:0];
  _RAND_98 = {2{`RANDOM}};
  pgbuf_div8_47 = _RAND_98[63:0];
  _RAND_99 = {2{`RANDOM}};
  pgbuf_div8_48 = _RAND_99[63:0];
  _RAND_100 = {2{`RANDOM}};
  pgbuf_div8_49 = _RAND_100[63:0];
  _RAND_101 = {2{`RANDOM}};
  pgbuf_div8_50 = _RAND_101[63:0];
  _RAND_102 = {2{`RANDOM}};
  pgbuf_div8_51 = _RAND_102[63:0];
  _RAND_103 = {2{`RANDOM}};
  pgbuf_div8_52 = _RAND_103[63:0];
  _RAND_104 = {2{`RANDOM}};
  pgbuf_div8_53 = _RAND_104[63:0];
  _RAND_105 = {2{`RANDOM}};
  pgbuf_div8_54 = _RAND_105[63:0];
  _RAND_106 = {2{`RANDOM}};
  pgbuf_div8_55 = _RAND_106[63:0];
  _RAND_107 = {2{`RANDOM}};
  pgbuf_div8_56 = _RAND_107[63:0];
  _RAND_108 = {2{`RANDOM}};
  pgbuf_div8_57 = _RAND_108[63:0];
  _RAND_109 = {2{`RANDOM}};
  pgbuf_div8_58 = _RAND_109[63:0];
  _RAND_110 = {2{`RANDOM}};
  pgbuf_div8_59 = _RAND_110[63:0];
  _RAND_111 = {2{`RANDOM}};
  pgbuf_div8_60 = _RAND_111[63:0];
  _RAND_112 = {2{`RANDOM}};
  pgbuf_div8_61 = _RAND_112[63:0];
  _RAND_113 = {2{`RANDOM}};
  pgbuf_div8_62 = _RAND_113[63:0];
  _RAND_114 = {2{`RANDOM}};
  pgbuf_div8_63 = _RAND_114[63:0];
  _RAND_115 = {1{`RANDOM}};
  pgbuf_uart_pos = _RAND_115[11:0];
  _RAND_116 = {1{`RANDOM}};
  pgbuf_cpu_pos = _RAND_116[11:0];
  _RAND_117 = {1{`RANDOM}};
  wt_byte_cnt = _RAND_117[3:0];
  _RAND_118 = {1{`RANDOM}};
  wt_byte_buf_0 = _RAND_118[7:0];
  _RAND_119 = {1{`RANDOM}};
  wt_byte_buf_1 = _RAND_119[7:0];
  _RAND_120 = {1{`RANDOM}};
  wt_byte_buf_2 = _RAND_120[7:0];
  _RAND_121 = {1{`RANDOM}};
  wt_byte_buf_3 = _RAND_121[7:0];
  _RAND_122 = {1{`RANDOM}};
  wt_byte_buf_4 = _RAND_122[7:0];
  _RAND_123 = {1{`RANDOM}};
  wt_byte_buf_5 = _RAND_123[7:0];
  _RAND_124 = {1{`RANDOM}};
  wt_byte_buf_6 = _RAND_124[7:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
