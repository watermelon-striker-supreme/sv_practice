module shift4 (
  input logic clk,
  input logic rst_n, en, din,
  output logic [3:0] q
);
  always_ff @(posedge clk) begin
    if (rst_n == 0) q <= 4'b0000;
      else if (en == 1) q <= {q[2:0], din};
  end
endmodule