module shift4_rx (
  input logic clk, rst_n, en, din,
  output logic [3:0] q,
  output logic valid
);
  logic [1:0] cnt;
  
  always_ff @(posedge clk) begin
    
    if (rst_n == 0) begin
      q <= 4'b0000;
      cnt <= 2'd0;
      valid <= 1'b0;
    end
    
    else if (en == 1) begin
      q <= {q[2:0], din};
    
      if (cnt == 2'd3) begin
        cnt <= 2'd0;
        valid <= 1'b1;
      end
    
   	  else begin
        cnt <= cnt + 2'd1; 
        valid <= 1'b0;
      end
    end
    
  	else
      valid <= 1'b0;
    
  end
endmodule