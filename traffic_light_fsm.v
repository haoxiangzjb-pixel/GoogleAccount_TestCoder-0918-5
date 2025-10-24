// Traffic Light Controller using Finite State Machine
// Designed for a simple intersection with North-South and East-West roads

module traffic_light_fsm (
    input wire clk,
    input wire reset,
    output reg [2:0] ns_light,  // North-South light: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] ew_light   // East-West light: [2]Red, [1]Yellow, [0]Green
);

    // Define states for the traffic light FSM
    parameter IDLE = 3'b000,
              NS_GREEN = 3'b001,
              NS_YELLOW = 3'b010,
              EW_GREEN = 3'b011,
              EW_YELLOW = 3'b100;

    reg [2:0] current_state, next_state;
    
    // Timer for controlling state duration
    reg [23:0] timer;  // 24-bit timer for longer durations
    parameter NS_GREEN_TIME = 24'd5000000,  // 5 seconds at 1MHz clock
              NS_YELLOW_TIME = 24'd2000000, // 2 seconds at 1MHz clock
              EW_GREEN_TIME = 24'd5000000,  // 5 seconds at 1MHz clock
              EW_YELLOW_TIME = 24'd2000000; // 2 seconds at 1MHz clock

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= IDLE;
            timer <= 24'd0;
        end else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                timer <= 24'd0;  // Reset timer when changing states
            end else begin
                timer <= timer + 24'd1;  // Increment timer
            end
        end
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: begin
                if (timer >= 24'd999999)  // Brief idle time
                    next_state = NS_GREEN;
                else
                    next_state = IDLE;
            end
            NS_GREEN: begin
                if (timer >= NS_GREEN_TIME)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
            end
            NS_YELLOW: begin
                if (timer >= NS_YELLOW_TIME)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
            end
            EW_GREEN: begin
                if (timer >= EW_GREEN_TIME)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
            end
            EW_YELLOW: begin
                if (timer >= EW_YELLOW_TIME)
                    next_state = NS_GREEN;  // Cycle back to NS green
                else
                    next_state = EW_YELLOW;
            end
            default: next_state = IDLE;
        endcase
    end

    // Output logic - set traffic light states based on FSM state
    always @(*) begin
        case (current_state)
            IDLE: begin
                ns_light = 3'b100;  // NS: Red
                ew_light = 3'b100;  // EW: Red
            end
            NS_GREEN: begin
                ns_light = 3'b001;  // NS: Green
                ew_light = 3'b100;  // EW: Red
            end
            NS_YELLOW: begin
                ns_light = 3'b010;  // NS: Yellow
                ew_light = 3'b100;  // EW: Red
            end
            EW_GREEN: begin
                ns_light = 3'b100;  // NS: Red
                ew_light = 3'b001;  // EW: Green
            end
            EW_YELLOW: begin
                ns_light = 3'b100;  // NS: Red
                ew_light = 3'b010;  // EW: Yellow
            end
            default: begin
                ns_light = 3'b100;  // NS: Red (safe state)
                ew_light = 3'b100;  // EW: Red (safe state)
            end
        endcase
    end

endmodule

// Testbench for the traffic light controller
module traffic_light_tb;
    reg clk, reset;
    wire [2:0] ns_light, ew_light;
    
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    initial begin
        // Initialize inputs
        clk = 0;
        reset = 1;
        
        #100 reset = 0;  // Release reset after 100 time units
        
        // Run simulation for a while to observe state transitions
        #50000;
        $finish;
    end
    
    // Generate clock with 1us period (1MHz)
    always #500 clk = ~clk;  // Toggle every 500ns for 1MHz clock
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | NS Light: %b | EW Light: %b | State: %s", 
                 $time, ns_light, ew_light, 
                 (uut.current_state == uut.IDLE) ? "IDLE" :
                 (uut.current_state == uut.NS_GREEN) ? "NS_GREEN" :
                 (uut.current_state == uut.NS_YELLOW) ? "NS_YELLOW" :
                 (uut.current_state == uut.EW_GREEN) ? "EW_GREEN" :
                 (uut.current_state == uut.EW_YELLOW) ? "EW_YELLOW" : "UNKNOWN");
    end
endmodule