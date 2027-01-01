`timescale 1ns / 1ps
module shift4_rx_tb;
  logic clk = 0, rst_n, en, din;
  logic [3:0] q;
  logic valid;
  
  shift4_rx uut (
    .clk (clk),
    .rst_n (rst_n),
    .en (en),
    .din (din),
    .q (q),
    .valid (valid)
    );
    
    always #5 clk = ~clk;
    
    initial begin
      rst_n = 0;
      #10
      $display("after reset q: %b valid: %d", q, valid);
      
      rst_n = 1;
      en = 1;
      
      din = 1;
      repeat (1) @(posedge clk);
      #1
      $display("q: %b valid: %d", q, valid);
      
      din = 0;
      repeat (1) @(posedge clk);
      #1
      $display("q: %b valid: %d", q, valid);
      
      din = 1;
      repeat (1) @(posedge clk);
      #1
      $display("q: %b valid: %d", q, valid);
      
      din = 0;
      repeat (1) @(posedge clk);
      #1
      $display("q: %b valid: %d", q, valid);
      
      en = 0;
      repeat (4) @(posedge clk);
      #1
      $display("after en=0 for four cycles q: %b valid: %d", q, valid);
      
      rst_n = 0;
      repeat (1) @(posedge clk);
      #1
      $display("after reset q: %b valid: %d", q, valid);
                   
      rst_n = 1;
      en = 1;
      
      din = 0;
      repeat (1) @(posedge clk);
      #1
      $display("q: %b valid: %d", q, valid);
      
      din = 1;
      repeat (1) @(posedge clk);
      #1
      $display("q: %b valid: %d", q, valid);
      
      din = 1;
      repeat (1) @(posedge clk);
      #1
      $display("q: %b valid: %d", q, valid);
      
      din = 1;
      repeat (1) @(posedge clk);
      #1
      $display("q: %b valid: %d", q, valid);
      
      $finish;
    end
endmodule