// Testbench for D Flip-Flop
module dff_testbench();
  
  // Declaration of signals
  reg clk;
  reg rst;
  reg d;
  wire q;

  // Instantiate the D Flip-Flop module (assuming it's named dff)
  dff uut (
    .clk(clk),
    .rst(rst),
    .d(d),
    .q(q)
  );

  // Clock generation - 10 time units period
  initial begin
    clk = 0;
    forever #5 clk = ~clk; // Toggle clk every 5 time units to get 10 time unit period
  end

  // Test stimulus
  initial begin
    // Initialize signals
    rst = 1;
    d = 0;
    #10; // Wait for 10 time units

    // Release reset
    rst = 0;
    #10;

    // Test different input values
    d = 1;
    #20;

    d = 0;
    #20;

    d = 1;
    #20;

    // Test reset functionality
    rst = 1;
    #10;

    rst = 0;
    #10;

    // End simulation
    $finish;
  end

  // Monitor output
  initial begin
    $monitor("Time: %0t, clk: %b, rst: %b, d: %b, q: %b", $time, clk, rst, d, q);
  end

endmodule