// Traffic Light Controller using Finite State Machine
// Designed with Verilog

module traffic_light_fsm(
    input wire clk,           // System clock
    input wire reset,         // Reset signal
    output reg [2:0] NS_light, // North-South traffic light (Red=0, Yellow=1, Green=2)
    output reg [2:0] EW_light  // East-West traffic light (Red=0, Yellow=1, Green=2)
);

    // Define states for the traffic light FSM
    parameter IDLE = 3'b000,
              NS_GREEN = 3'b001,    // North-South Green, East-West Red
              NS_YELLOW = 3'b010,   // North-South Yellow, East-West Red
              EW_GREEN = 3'b011,    // North-South Red, East-West Green
              EW_YELLOW = 3'b100;   // North-South Red, East-West Yellow

    reg [2:0] current_state, next_state;
    
    // Timer for state duration
    reg [23:0] counter;  // 24-bit counter for timing
    parameter NS_GREEN_TIME = 24'd5000000,  // 5 seconds at 1MHz clock
              NS_YELLOW_TIME = 24'd1000000, // 1 second at 1MHz clock
              EW_GREEN_TIME = 24'd5000000,  // 5 seconds at 1MHz clock
              EW_YELLOW_TIME = 24'd1000000; // 1 second at 1MHz clock

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= IDLE;
            counter <= 24'b0;
        end
        else begin
            current_state <= next_state;
            if (next_state != current_state) begin
                counter <= 24'b0;  // Reset counter when changing states
            end
            else begin
                counter <= counter + 1'b1;  // Increment counter
            end
        end
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: next_state = NS_GREEN;
            
            NS_GREEN: begin
                if (counter >= NS_GREEN_TIME - 1)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
            end
            
            NS_YELLOW: begin
                if (counter >= NS_YELLOW_TIME - 1)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
            end
            
            EW_GREEN: begin
                if (counter >= EW_GREEN_TIME - 1)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
            end
            
            EW_YELLOW: begin
                if (counter >= EW_YELLOW_TIME - 1)
                    next_state = NS_GREEN;
                else
                    next_state = EW_YELLOW;
            end
            
            default: next_state = IDLE;
        endcase
    end

    // Output logic - set light colors based on state
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            NS_light <= 3'b000;  // Turn off all lights initially
            EW_light <= 3'b000;  // Turn off all lights initially
        end
        else begin
            case (current_state)
                NS_GREEN: begin
                    NS_light <= 3'b010;  // Green for North-South
                    EW_light <= 3'b100;  // Red for East-West
                end
                
                NS_YELLOW: begin
                    NS_light <= 3'b001;  // Yellow for North-South
                    EW_light <= 3'b100;  // Red for East-West
                end
                
                EW_GREEN: begin
                    NS_light <= 3'b100;  // Red for North-South
                    EW_light <= 3'b010;  // Green for East-West
                end
                
                EW_YELLOW: begin
                    NS_light <= 3'b100;  // Red for North-South
                    EW_light <= 3'b001;  // Yellow for East-West
                end
                
                default: begin
                    NS_light <= 3'b000;  // All lights off
                    EW_light <= 3'b000;  // All lights off
                end
            endcase
        end
    end

endmodule

// Testbench for traffic light controller
module traffic_light_tb;
    reg clk;
    reg reset;
    wire [2:0] NS_light;
    wire [2:0] EW_light;
    
    // Instantiate the traffic light module
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .NS_light(NS_light),
        .EW_light(EW_light)
    );
    
    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period (100MHz)
    end
    
    // Initialize and run test
    initial begin
        $display("Time, NS_light, EW_light, State");
        $monitor("%0t, NS=%b, EW=%b", $time, NS_light, EW_light);
        
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for 20 seconds (at 1MHz equivalent)
        #200000000;
        
        $finish;
    end
endmodule