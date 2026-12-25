`timescale 1ns / 1ps

module adder4_tb;
  logic [3:0] a;
  logic [3:0] b;
  logic [4:0] sum;
  
  adder4 uut (
    .a (a),
    .b (b),
    .sum (sum)
  );
    
    initial begin
      $dumpfile("dump.vcd");
      $dumpvars(0, adder4_tb);
      a = 3; b = 5; $display("%0d", sum);
      #10
      a = 15; b = 1; $display("%0d", sum);
      #10
      a = 0; b = 0; $display("%0d", sum);
      #10
      a = 10; b = 7; $display("%0d", sum);
      $finish;
    end
endmodule