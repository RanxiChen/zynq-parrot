// Volatile FASE reset. AXI guards use the unmodified board reset.
module fase_stage1_reset #(
    parameter integer HOLD_CYCLES = 32,
    parameter integer TIMEOUT_CYCLES = 5000000
)(
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clock CLK" *)
    (* X_INTERFACE_PARAMETER = "ASSOCIATED_RESET resetn" *)
    input wire clock,
    (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_LOW" *)
    input wire resetn,
    input wire ddr_ready,
    input wire controller_ready,
    input wire dma_isolated,
    input wire memory_isolated,
    input wire io_isolated,
    input wire [1:0] bar_command,
    input wire [1:0] vio_command,
    output wire isolate_dma,
    output wire isolate_outputs,
    output wire soc_reset,
    output wire use_uart,
    output wire transport_ready,
    output wire [15:0] status
);
    localparam [2:0] IDLE = 0, DRAIN_DMA = 1, DRAIN_OUTPUTS = 2,
                     RESET_SOC = 3, OPEN_OUTPUTS = 4, INIT_SOC = 5, OPEN_DMA = 6;

    reg [2:0] state;
    reg [1:0] previous_vio;
    reg selected_uart, next_uart, fault;
    reg [7:0] epoch;
    localparam integer COUNTER_BITS = $clog2(TIMEOUT_CYCLES + 1);
    localparam [COUNTER_BITS-1:0] HOLD_LAST = HOLD_CYCLES[COUNTER_BITS-1:0] - 1'b1;
    localparam [COUNTER_BITS-1:0] TIMEOUT_LAST = TIMEOUT_CYCLES[COUNTER_BITS-1:0] - 1'b1;
    reg [COUNTER_BITS-1:0] elapsed;
    wire ddrc_ok;

    // DDR calibration comes from the MIG UI clock domain.
    (* ASYNC_REG = "TRUE" *) reg [1:0] ddr_sync;
    always @(posedge clock) begin
        if (!resetn)
            ddr_sync <= 0;
        else
            ddr_sync <= {ddr_sync[0], ddr_ready};
    end
    assign ddrc_ok = ddr_sync[1];

    wire vio_changed = vio_command != previous_vio && vio_command != 0;
    wire [1:0] command = vio_changed ? vio_command : bar_command;
    wire busy = state != IDLE;
    assign isolate_dma = busy && state != OPEN_DMA;
    assign isolate_outputs = state == DRAIN_OUTPUTS || state == RESET_SOC;
    assign soc_reset = state == RESET_SOC;
    // VHDL keeps the DDR and PCIe resets out of this path.
    assign use_uart = selected_uart;
    assign transport_ready = resetn && ddrc_ok && controller_ready && !busy && !fault;
    assign status = {epoch, 3'b0, ddrc_ok, transport_ready, fault, selected_uart, busy};

    always @(posedge clock) begin
        if (!resetn) begin
            state <= IDLE;
            selected_uart <= 0;
            next_uart <= 0;
            previous_vio <= 0;
            fault <= 0;
            epoch <= 0;
            elapsed <= 0;
        end else begin
            previous_vio <= vio_command;
            if (busy)
                elapsed <= elapsed + 1'b1;
            case (state)
                IDLE: if (command != 0) begin
                    next_uart <= command == 1 ? selected_uart : command == 3;
                    state <= DRAIN_DMA;
                    elapsed <= 0;
                    epoch <= epoch + 1'b1;
                    fault <= 0;
                end
                DRAIN_DMA: if (dma_isolated) begin
                    state <= DRAIN_OUTPUTS;
                end
                DRAIN_OUTPUTS: if (memory_isolated && io_isolated) begin
                    state <= RESET_SOC;
                    elapsed <= 0;
                end
                RESET_SOC: begin
                    selected_uart <= next_uart;
                    if (elapsed == HOLD_LAST)
                        state <= OPEN_OUTPUTS;
                end
                OPEN_OUTPUTS: if (!memory_isolated && !io_isolated) begin
                    state <= INIT_SOC;
                end
                INIT_SOC: if (controller_ready) begin
                    state <= OPEN_DMA;
                end
                OPEN_DMA: if (!dma_isolated) begin
                    state <= IDLE;
                end
                default: state <= IDLE;
            endcase
            if (busy && elapsed == TIMEOUT_LAST) begin
                fault <= 1;
                state <= IDLE;
            end
        end
    end
endmodule
