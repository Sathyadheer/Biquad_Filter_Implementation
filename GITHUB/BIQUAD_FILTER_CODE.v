`timescale 1ns / 1ps

// Company: 
// Engineer: 
// 
// Create Date: 07.04.2025 19:05:32
// Module Name: biquad_filter

module biquad_filter(inp,a,b,c,d,clk,rst,out);
input [5:0]a,b,c,d;
input clk,rst;
input [31:0]inp;
output reg [31:0]out;

reg [31:0]R1,R2;
reg [31:0]Da1,Dm1;
reg [31:0]add_inp1,add_inp2;
reg [31:0]add_out;
reg [31:0]mult1,mult2;
reg [31:0]mult_out;
reg [1:0]c1;

always @(*) begin
  add_out = add_inp1 + add_inp2;
  mult_out = mult1 * mult2;
end

parameter s0=0, s1=1, s2=2, s3=3;

always @(posedge clk) begin
  if(rst) begin
    R1 <= 0; R2 <= 0;
    Da1 <= 0; Dm1 <= 0;
    c1 <= 1;
    out <= 0;
  end else begin
    c1 <= c1 + 1;
    Da1 <= add_out;
    Dm1 <= mult_out;
    case(c1)
      s0: begin
        add_inp1 <= add_out;
        add_inp2 <= R1;
        mult1 <= d;
        mult2 <= R2;
        R1 <= Dm1;
        R2 <= R1;
      end
      s1: begin
        add_inp1 <= Dm1;
        add_inp2 <= R1;
        mult1 <= b;
        mult2 <= R2;
        out <= add_out;
      end
      s2: begin
        add_inp1 <= add_out;
        add_inp2 <= inp;
        mult1 <= c;
        mult2 <= R2;
      end
      s3: begin
        add_inp1 <= Dm1;
        add_inp2 <= R1;
        mult1 <= a;
        mult2 <= add_out;
        R1 <= Da1;
      end
    endcase
  end
end
endmodule
