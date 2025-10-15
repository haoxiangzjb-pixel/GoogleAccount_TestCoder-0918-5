// Testbench for D Flip-Flop
`timescale 1ns/1ps

module dff_testbench;
  
  // D Flip-Flop inputs and outputs
  reg clk;
  reg reset;
  reg d;
  wire q, q_bar;
  
  // Instantiate the D Flip-Flop module
  d_flip_flop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation - 10ns period
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle clk every 5ns to get 10ns period
  end
  
  // Test stimulus
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Apply reset
    #10;
    reset = 0;
    
    // Test different input combinations
    #15;
    d = 1;  // Set D to 1
    #20;
    d = 0;  // Set D to 0
    #20;
    d = 1;  // Set D to 1
    #20;
    d = 0;  // Set D to 0
    
    // Apply reset again
    #10;
    reset = 1;
    #10;
    reset = 0;
    
    // Continue with more tests
    d = 1;
    #20;
    d = 0;
    #20;
    
    // End simulation
    #20;
    $display("Simulation finished");
    $finish;
  end
  
  // Monitor signals
  initial begin
    $monitor("Time=%0t | Reset=%b | D=%b | Q=%b | Q_bar=%b", $time, reset, d, q, q_bar);
  end

endmodule

// D Flip-Flop Module (for reference/testing)
module d_flip_flop (
  input clk,
  input reset,
  input d,
  output reg q,
  output wire q_bar
);

  assign q_bar = ~q;

  always @(posedge clk or posedge reset) begin
    if (reset)
      q <= 0;
    else
      q <= d;
  end

endmodule