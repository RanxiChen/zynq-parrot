// Pack or unpack up to four consecutive bytes per cycle, least significant byte first.
module fase_byte_fifo (
    input wire clock,
    input wire clear,
    input wire [2:0] push_bytes,
    input wire [31:0] push_data,
    input wire [2:0] pop_bytes,
    output wire [31:0] pop_data,
    output reg [9:0] count
);
    reg [8:0] read_pointer, write_pointer;
    wire [7:0] bank_data [0:3];

    // Consecutive bytes map to distinct banks, including across ring wrap.
    for (genvar bank = 0; bank < 4; bank = bank + 1) begin : banks
        localparam [1:0] BANK = bank;
        reg [7:0] ram [0:127];
        wire [1:0] write_lane = BANK - write_pointer[1:0];
        wire [1:0] read_lane = BANK - read_pointer[1:0];
        wire [8:0] write_index = write_pointer + {7'b0, write_lane};
        wire [8:0] read_index = read_pointer + {7'b0, read_lane};
        always @(posedge clock) begin
            if (!clear && {1'b0, write_lane} < push_bytes)
                ram[write_index[8:2]] <= push_data[8 * write_lane +: 8];
        end
        assign bank_data[bank] = ram[read_index[8:2]];
    end

    for (genvar lane = 0; lane < 4; lane = lane + 1) begin : lanes
        localparam [1:0] LANE = lane;
        wire [1:0] bank = read_pointer[1:0] + LANE;
        assign pop_data[8 * lane +: 8] = bank_data[bank];
    end

    always @(posedge clock) begin
        if (clear) begin
            read_pointer <= 0;
            write_pointer <= 0;
            count <= 0;
        end else begin
            read_pointer <= read_pointer + {6'b0, pop_bytes};
            write_pointer <= write_pointer + {6'b0, push_bytes};
            count <= count + {7'b0, push_bytes} - {7'b0, pop_bytes};
        end
    end
endmodule
