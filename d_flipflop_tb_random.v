// Testbench for D-Flip-Flop
`timescale 1ns/1ps

module d_flipflop_tb;

    // Declare signals
    reg clk;
    reg reset;
    reg d;
    wire q;
    wire q_bar;

    // Instantiate the D-Flip-Flop
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation - 10ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Toggle clock every 5 time units (10ns period)
    end

    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Apply reset
        #10;
        $display("Time: %0t, Reset=1, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        // Release reset
        reset = 0;
        #10;
        $display("Time: %0t, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        // Test data input
        d = 1;
        #10;
        $display("Time: %0t, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        d = 0;
        #10;
        $display("Time: %0t, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        d = 1;
        #10;
        $display("Time: %0t, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        // Final reset
        reset = 1;
        #10;
        $display("Time: %0t, Reset=1, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        // End simulation
        #20;
        $finish;
    end

    // Monitor all signals
    initial begin
        $monitor("Time: %0t | CLK=%b RESET=%b D=%b | Q=%b Q_BAR=%b", $time, clk, reset, d, q, q_bar);
    end

endmodule