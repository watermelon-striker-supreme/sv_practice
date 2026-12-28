module counter4 (
  input logic clk,
  input logic rst_n,
  input logic en,
  output logic [3:0] count
);
  always_ff @(posedge clk) begin
    if (rst_n == 0) count <= 0;
  else if (en == 1) count <= count + 1;
  end
endmodule