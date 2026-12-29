`timescale 1ns / 1ps
module shift4_tb;
  logic clk = 0;
  logic rst_n, en, din;
  logic [3:0] q;
  
  shift4 uut (
    .clk (clk),
    .rst_n (rst_n),
    .en (en),
    .din (din),
    .q (q)
  );
  
  always #5 clk = ~clk;
  
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, shift4_tb);
    
    rst_n = 0;
    #10
    $display("q after reset: q = %b", q);
    
    rst_n = 1;
    en = 1;
    din = 1;
    
    repeat (1) @(posedge clk);
    #10
    $display("q after din = 1 for one cycle: q = %b", q);
    din = 0;
    
    en = 0;
    repeat (10) @(posedge clk);
    $display("q after en = 0 for 10 cycles: q = %b", q);
    
    $display("now with en = 1:");
    en = 1;
    
    repeat (1) @(posedge clk);
    #1
    $display("q after din = 0 for one cycle after: q = %b", q);
    
    repeat (1) @(posedge clk);
    #1
    $display("q after din = 0 for another cycle after: q = %b", q);
    
    repeat (1) @(posedge clk);
    #1
    $display("q after din = 0 for another cycle: q = %b", q);
    
    repeat (1) @(posedge clk);
    #1
    $display("q after din = 0 for another cycle: q = %b", q);
    
    $finish;
    
  end
endmodule