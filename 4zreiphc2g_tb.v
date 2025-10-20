// Testbench for D Flip-Flop module
`timescale 1ns/1ps

module dff_testbench();
  
  // Declare signals
  reg clk;
  reg reset;
  reg d;
  wire q;
  wire q_bar;
  
  // Instantiate the D flip-flop module
  dff uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation - 10ns period
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle clk every 5ns (10ns period)
  end
  
  // Test sequence
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Wait for a bit to let everything initialize
    #10;
    
    // Test reset functionality
    $display("Time: %0t - Reset test: q = %b, q_bar = %b", $time, q, q_bar);
    
    // Release reset and test different inputs
    reset = 0;
    #10;
    
    // Test with d = 0
    d = 0;
    #15;  // Wait for a few clock cycles
    $display("Time: %0t - D=0 test: q = %b, q_bar = %b", $time, q, q_bar);
    
    // Test with d = 1
    d = 1;
    #15;  // Wait for a few clock cycles
    $display("Time: %0t - D=1 test: q = %b, q_bar = %b", $time, q, q_bar);
    
    // Test toggling
    d = 0;
    #15;
    $display("Time: %0t - D=0 test: q = %b, q_bar = %b", $time, q, q_bar);
    
    d = 1;
    #15;
    $display("Time: %0t - D=1 test: q = %b, q_bar = %b", $time, q, q_bar);
    
    // Test reset again
    reset = 1;
    #10;
    $display("Time: %0t - Reset test: q = %b, q_bar = %b", $time, q, q_bar);
    
    // Finish simulation
    #20;
    $finish;
  end
  
endmodule