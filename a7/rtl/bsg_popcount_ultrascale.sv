// Parameterized population count with a static adder tree for Vivado 2022.2.
module bsg_popcount #(parameter int width_p = 1)
  (input wire [width_p-1:0] i
   , output wire [$clog2(width_p+1)-1:0] o
   );
  localparam int leaves_lp = 1 << $clog2(width_p);
  localparam int count_width_lp = $clog2(width_p+1);
  wire [count_width_lp-1:0] count [1:2*leaves_lp-1];

  for (genvar bit_id = 0; bit_id < leaves_lp; bit_id++) begin : g_leaf
    if (bit_id < width_p) assign count[leaves_lp+bit_id] = count_width_lp'(i[bit_id]);
    else assign count[leaves_lp+bit_id] = '0;
  end
  for (genvar node = 1; node < leaves_lp; node++) begin : g_add
    assign count[node] = count[2*node] + count[2*node+1];
  end
  assign o = count[1];
endmodule
