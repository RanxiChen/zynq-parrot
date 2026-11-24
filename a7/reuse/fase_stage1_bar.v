// Private FASE BAR. Each TX write carries up to four bytes, least-significant byte first.
module fase_stage1_bar #(parameter ALLOW_LINK_SWITCH = 1) (
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 aclk CLK" *)
    (* X_INTERFACE_PARAMETER = "ASSOCIATED_BUSIF S_AXI, ASSOCIATED_RESET aresetn" *)
    input wire aclk,
    (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_LOW" *)
    input wire aresetn,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWADDR" *)
    (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXI, PROTOCOL AXI4LITE, DATA_WIDTH 32, ADDR_WIDTH 32, READ_WRITE_MODE READ_WRITE" *)
    input wire [31:0] s_axi_awaddr,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWPROT" *)
    input wire [2:0] s_axi_awprot,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWVALID" *)
    input wire s_axi_awvalid,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWREADY" *)
    output wire s_axi_awready,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WDATA" *)
    input wire [31:0] s_axi_wdata,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WSTRB" *)
    input wire [3:0] s_axi_wstrb,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WVALID" *)
    input wire s_axi_wvalid,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WREADY" *)
    output wire s_axi_wready,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BRESP" *)
    output reg [1:0] s_axi_bresp,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BVALID" *)
    output reg s_axi_bvalid,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BREADY" *)
    input wire s_axi_bready,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARADDR" *)
    input wire [31:0] s_axi_araddr,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARPROT" *)
    input wire [2:0] s_axi_arprot,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARVALID" *)
    input wire s_axi_arvalid,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARREADY" *)
    output wire s_axi_arready,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *)
    output reg [31:0] s_axi_rdata,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RRESP" *)
    output reg [1:0] s_axi_rresp,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RVALID" *)
    output reg s_axi_rvalid,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RREADY" *)
    input wire s_axi_rready,

    output wire [7:0] req_bits,
    output wire req_valid,
    input wire req_ready,
    input wire [7:0] resp_bits,
    input wire resp_valid,
    output wire resp_ready,

    input wire transport_ready,
    input wire use_uart,
    input wire soc_reset,
    input wire [15:0] status,
    output reg [1:0] command
);
    localparam [31:0] TX_COUNT = 32'h04, RX_COUNT = 32'h08, ABI_ID = 32'h0c,
                      CONTROL = 32'h30, STATUS = 32'h34;
    localparam [1:0] OKAY = 2'b00, SLVERR = 2'b10;

    reg aw_pending, w_pending;
    reg [31:0] write_address, write_data;
    reg [3:0] write_strobe;
    wire [9:0] tx_count, rx_count;
    wire [31:0] tx_data, rx_data;

    function [2:0] tx_length(input [31:0] address);
        case (address)
            32'h10: tx_length = 1;
            32'h14: tx_length = 2;
            32'h18: tx_length = 3;
            32'h1c: tx_length = 4;
            default: tx_length = 0;
        endcase
    endfunction

    function [2:0] rx_length(input [31:0] address);
        case (address)
            32'h20: rx_length = 1;
            32'h24: rx_length = 2;
            32'h28: rx_length = 3;
            32'h2c: rx_length = 4;
            default: rx_length = 0;
        endcase
    endfunction

    assign s_axi_awready = aresetn && !aw_pending && !s_axi_bvalid;
    assign s_axi_wready = aresetn && !w_pending && !s_axi_bvalid;
    assign s_axi_arready = aresetn && !s_axi_rvalid;

    wire pcie_selected = aresetn && transport_ready && !use_uart;
    wire clear_queues = !aresetn || soc_reset;
    wire write_request = aw_pending && w_pending;
    wire [2:0] write_count = tx_length(write_address);
    wire [2:0] read_count = rx_length(s_axi_araddr);
    wire valid_tx = pcie_selected && write_count != 0 &&
                    tx_count <= 10'd512 - {7'b0, write_count};
    wire valid_control = write_address == CONTROL && !status[0] &&
                         write_data >= 1 && write_data <= (ALLOW_LINK_SWITCH ? 3 : 1);
    wire push_tx = write_request && write_strobe == 4'hf && valid_tx;
    wire pop_rx = pcie_selected && s_axi_arvalid && s_axi_arready &&
                  read_count != 0 && rx_count >= {7'b0, read_count};

    assign req_bits = tx_data[7:0];
    assign req_valid = pcie_selected && tx_count != 0;
    assign resp_ready = pcie_selected && rx_count < 512;
    fase_byte_fifo to_controller (
        .clock(aclk), .clear(clear_queues), .count(tx_count),
        .push_bytes(push_tx ? write_count : 3'd0), .push_data(write_data),
        .pop_bytes(req_valid && req_ready ? 3'd1 : 3'd0), .pop_data(tx_data)
    );
    fase_byte_fifo to_host (
        .clock(aclk), .clear(clear_queues), .count(rx_count),
        .push_bytes(resp_ready && resp_valid ? 3'd1 : 3'd0), .push_data({24'b0, resp_bits}),
        .pop_bytes(pop_rx ? read_count : 3'd0), .pop_data(rx_data)
    );

    always @(posedge aclk) begin
        if (!aresetn) begin
            aw_pending <= 0;
            w_pending <= 0;
            write_address <= 0;
            write_strobe <= 0;
            write_data <= 0;
            s_axi_bvalid <= 0;
            s_axi_bresp <= OKAY;
            command <= 0;
        end else begin
            command <= 0;
            if (s_axi_awvalid && s_axi_awready) begin
                aw_pending <= 1;
                write_address <= s_axi_awaddr;
            end
            if (s_axi_wvalid && s_axi_wready) begin
                w_pending <= 1;
                write_strobe <= s_axi_wstrb;
                write_data <= s_axi_wdata;
            end
            if (s_axi_bvalid && s_axi_bready)
                s_axi_bvalid <= 0;
            if (write_request) begin
                aw_pending <= 0;
                w_pending <= 0;
                s_axi_bvalid <= 1;
                s_axi_bresp <= SLVERR;
                if (write_strobe == 4'hf && (valid_tx || valid_control))
                    s_axi_bresp <= OKAY;
                if (write_strobe == 4'hf && valid_control)
                    command <= write_data[1:0];
            end
        end
    end

    always @(posedge aclk) begin
        if (!aresetn) begin
            s_axi_rvalid <= 0;
            s_axi_rdata <= 0;
            s_axi_rresp <= OKAY;
        end else begin
            if (s_axi_rvalid && s_axi_rready)
                s_axi_rvalid <= 0;
            if (s_axi_arvalid && s_axi_arready) begin
                s_axi_rvalid <= 1;
                s_axi_rresp <= OKAY;
                case (s_axi_araddr)
                    TX_COUNT: s_axi_rdata <= {22'b0, tx_count};
                    RX_COUNT: s_axi_rdata <= {22'b0, rx_count};
                    ABI_ID: s_axi_rdata <= 32'h46533333;
                    STATUS: s_axi_rdata <= {16'b0, status};
                    default: begin
                        s_axi_rresp <= pop_rx ? OKAY : SLVERR;
                        s_axi_rdata <= 0;
                        if (pop_rx) begin
                            case (read_count)
                                1: s_axi_rdata <= {24'b0, rx_data[7:0]};
                                2: s_axi_rdata <= {16'b0, rx_data[15:0]};
                                3: s_axi_rdata <= {8'b0, rx_data[23:0]};
                                4: s_axi_rdata <= rx_data;
                                default: s_axi_rdata <= 0;
                            endcase
                        end
                    end
                endcase
            end
        end
    end
endmodule
