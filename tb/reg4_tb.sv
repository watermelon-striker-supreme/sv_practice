`timescale 1ns / 1ps

module tb_reg4;
  logic clk = 0;
  logic rst_n, en;
  logic [3:0] d;
  logic [3:0] q;

  reg4 uut (
    .clk(clk),
    .rst_n(rst_n),
    .en(en),
    .d(d),
    .q(q)
  );

  always #5 clk = ~clk;

  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, reg4_tb);

    rst_n = 0; en = 0; d = 4'd0;
    #20;
    $display("after reset: q=%0d", q);

    rst_n = 1; en = 1; d = 4'd5;
    #20;
    $display("en=1, d=5: q=%0d", q);

    en = 0; d = 4'd9;
    #20;
    $display("en=0, d=9: q=%0d", q);

    en = 1; d = 4'd9;
    #20;
    $display("en=1, d=9: q=%0d", q);

    $finish;
  end