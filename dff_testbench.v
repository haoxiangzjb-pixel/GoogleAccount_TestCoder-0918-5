// Testbench for D Flip-Flop
`timescale 1ns/1ps

module dff_testbench;
  // Inputs
  reg clk;
  reg reset;
  reg d;
  
  // Outputs
  wire q;
  wire q_bar;
  
  // Instantiate the D flip-flop module
  // Assuming the module is named 'dff' with inputs clk, reset, d and outputs q, q_bar
  dff uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // 10ns period
  end
  
  // Test sequence
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Wait for a few clock cycles
    #20;
    
    // Release reset
    reset = 0;
    #10;
    
    // Test different input combinations
    // Test 1: d = 1
    d = 1;
    #20;
    
    // Test 2: d = 0
    d = 0;
    #20;
    
    // Test 3: d = 1 again
    d = 1;
    #20;
    
    // Test with reset
    reset = 1;
    #15;
    reset = 0;
    #20;
    
    // Finish simulation
    $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time: %0t | Reset: %b | D: %b | Q: %b | Q_bar: %b", 
             $time, reset, d, q, q_bar);
  end
  
endmodule