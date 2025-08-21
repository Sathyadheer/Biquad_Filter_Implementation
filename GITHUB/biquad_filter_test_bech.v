`timescale 1ns / 1ps

module test();
reg [5:0]a,b,c,d;
reg clk,rst;
reg [31:0]inp;
wire [31:0]out;

biquad_filter uut(inp,a,b,c,d,clk,rst,out);

always #5 clk = ~clk;

initial begin
  rst = 1; clk = 1;
  #200 rst = 0;
  a = 1; b = 1; c = 2; d = 2;
  inp = 0;

  #40 inp = 1;
  #40 inp = 2;
  #40 inp = 3;
  #40 inp = 4;
  #40 inp = 5;
  #40 inp = 6;
  #40 inp = 7;
  #40 inp = 8;
  #40 inp = 9;
  #40 inp = 10;
end
endmodule
