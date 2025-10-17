// Testbench for D-FlipFlop
module test_dff_tb;

    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Outputs
    wire q;
    
    // Instantiate the D-FlipFlop module
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time unit period
    end
    
    // Test stimulus
    initial begin
        // Initialize
        $display("Time\tCLK\tRESET\tD\tQ");
        $monitor("%0t\t%b\t%b\t%b\t%b", $time, clk, reset, d, q);
        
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
        
        // Test reset
        reset = 1;
        #10;
        
        reset = 0;
        #20;
        
        // Finish simulation
        $finish;
    end

endmodule