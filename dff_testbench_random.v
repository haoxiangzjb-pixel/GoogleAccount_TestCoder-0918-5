// Testbench for D Flip-Flop
module dff_testbench_random;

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
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period
    end
    
    // Test sequence
    initial begin
        // Initialize inputs
        reset = 1;
        d = 0;
        
        // Apply reset
        #10;
        reset = 0;
        
        // Test different input values
        #10 d = 1;
        #10 d = 0;
        #10 d = 1;
        #10 d = 0;
        
        // Test reset again
        #10 reset = 1;
        #10 reset = 0;
        
        // More tests
        #10 d = 1;
        #10 d = 0;
        
        // End simulation
        #20 $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | Reset: %b | D: %b | Q: %b", $time, reset, d, q);
    end

endmodule