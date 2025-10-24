// Testbench for D Flip-Flop
`timescale 1ns/1ps

module testbench_d_flipflop;

    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Output
    wire q;

    // Instantiate the D Flip-Flop module
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );

    // Clock generation - 10ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Toggle every 5ns to get 10ns period
    end

    // Test sequence
    initial begin
        // Initialize
        $display("Starting D Flip-Flop testbench");
        $monitor("Time: %0t | Reset: %b | D: %b | Q: %b", $time, reset, d, q);
        
        // Initialize signals
        reset = 1;
        d = 0;
        #10;
        
        // Release reset
        reset = 0;
        #10;
        
        // Test data input
        d = 1;
        #20;
        
        d = 0;
        #20;
        
        d = 1;
        #20;
        
        d = 0;
        #20;
        
        // Test reset functionality
        reset = 1;
        #10;
        
        reset = 0;
        #10;
        
        // More data tests
        d = 1;
        #20;
        
        d = 0;
        #20;
        
        // End simulation
        $display("Testbench completed");
        $finish;
    end

endmodule