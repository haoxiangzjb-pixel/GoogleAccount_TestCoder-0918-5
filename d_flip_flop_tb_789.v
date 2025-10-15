// Testbench for D Flip-Flop
module d_flip_flop_tb;
    // Declare signals
    reg d, clk, reset;
    wire q;

    // Instantiate the D Flip-Flop module
    // Assumes the D Flip-Flop module is named 'd_flip_flop'
    // and its file is 'd_flip_flop.v'
    d_flip_flop uut (
        .d(d),
        .clk(clk),
        .reset(reset),
        .q(q)
    );

    // Generate clock signal (50% duty cycle)
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // Toggle clk every 5 time units (period = 10)
    end

    // Generate test sequence
    initial begin
        // Initialize signals
        d = 0;
        reset = 1;

        // Apply reset
        #10; // Wait for 10 time units
        reset = 0;

        // Apply input sequence on rising edges
        #10; d = 1; // First rising edge: d=1
        #10; d = 0; // Second rising edge: d=0
        #10; d = 1; // Third rising edge: d=1
        #10; d = 1; // Fourth rising edge: d=1 (no change)
        #10; d = 0; // Fifth rising edge: d=0

        // Finish simulation
        #20;
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t | D: %b | CLK: %b | Reset: %b | Q: %b", $time, d, clk, reset, q);
    end

endmodule