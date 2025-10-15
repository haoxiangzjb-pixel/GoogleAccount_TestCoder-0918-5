// D Flip-Flop module
`timescale 1ns/1ps

module dff(clk, reset, d, q, q_bar);
  input clk;
  input reset;
  input d;
  output reg q;
  output wire q_bar;
  
  // Complement of q
  assign q_bar = ~q;
  
  // D flip-flop behavior
  always @(posedge clk or posedge reset) begin
    if (reset)
      q <= 0;  // Reset output to 0
    else
      q <= d;  // Store input value
  end
  
endmodule