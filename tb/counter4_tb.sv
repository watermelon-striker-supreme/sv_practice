`timescale 1ns / 1ps

module counter4_tb;
  logic clk = 0;
  logic rst_n;
  logic en;
  logic [3:0] count;
  
  counter4 uut (
    .clk (clk),
    .rst_n (rst_n),
    .en (en),
    .count (count)
  );
  
  always #5 clk = ~clk;
  
  initial begin
    rst_n = 0;
    #10;
    rst_n = 1;
    
    $dumpfile("dump.vcd");
    $dumpvars(0, counter4_tb);
    
    en = 1;
    repeat (4) @(posedge clk);
    #1;
    $display("After 4 cycles enabled: counter = %0d", count);
  
    en = 0;
  	repeat (2) @(posedge clk);
    #1;
    $display("After 2 cycles disabled afterwards: counter = %0d", count);
    
    rst_n = 0;
    #10;
    $display("After reset: counter = %0d", count);
    
    $finish;
  end
endmodule