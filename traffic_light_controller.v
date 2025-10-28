// Traffic Light Controller using Finite State Machine
// Designed for a simple traffic light system with pedestrian crossing

module traffic_light_controller (
    input wire clk,
    input wire reset,
    input wire pedestrian_request,  // Pedestrian button press
    output reg [2:0] ns_light,      // North-South lights: [2]=Red, [1]=Yellow, [0]=Green
    output reg [2:0] ew_light       // East-West lights: [2]=Red, [1]=Yellow, [0]=Green
);

    // Define states for the traffic light FSM
    typedef enum logic [2:0] {
        NS_GREEN    = 3'b000,  // North-South Green, East-West Red
        NS_YELLOW   = 3'b001,  // North-South Yellow, East-West Red
        EW_GREEN    = 3'b010,  // North-South Red, East-West Green
        EW_YELLOW   = 3'b011,  // North-South Red, East-West Yellow
        PED_WAIT    = 3'b100   // Pedestrian crossing state (when requested)
    } state_t;

    state_t current_state, next_state;

    // Counter for timing delays (simplified)
    reg [23:0] counter;
    parameter NS_GREEN_TIME = 24'd5000000;   // 5 seconds at 1MHz clock
    parameter YELLOW_TIME = 24'd2000000;     // 2 seconds at 1MHz clock
    parameter EW_GREEN_TIME = 24'd5000000;   // 5 seconds at 1MHz clock
    parameter PED_WAIT_TIME = 24'd7000000;   // 7 seconds for pedestrian crossing

    // State register
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= NS_GREEN;
            counter <= 24'd0;
        end else begin
            if (counter < 24'hFFFFFF) begin
                counter <= counter + 1;
            end
            
            current_state <= next_state;
            
            // Reset counter when state changes
            if (current_state != next_state) begin
                counter <= 24'd0;
            end
        end
    end

    // Next state logic
    always_comb begin
        case (current_state)
            NS_GREEN: begin
                if (pedestrian_request || counter >= NS_GREEN_TIME)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
            end
            
            NS_YELLOW: begin
                if (counter >= YELLOW_TIME)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
            end
            
            EW_GREEN: begin
                if (pedestrian_request || counter >= EW_GREEN_TIME)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
            end
            
            EW_YELLOW: begin
                if (counter >= YELLOW_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = EW_YELLOW;
            end
            
            default: next_state = NS_GREEN;
        endcase
    end

    // Output logic - light assignments based on current state
    always_comb begin
        // Default: all lights off (shouldn't occur in normal operation)
        ns_light = 3'b000;
        ew_light = 3'b000;
        
        case (current_state)
            NS_GREEN: begin
                ns_light = 3'b001;  // NS Green ON
                ew_light = 3'b100;  // EW Red ON
            end
            
            NS_YELLOW: begin
                ns_light = 3'b010;  // NS Yellow ON
                ew_light = 3'b100;  // EW Red ON
            end
            
            EW_GREEN: begin
                ns_light = 3'b100;  // NS Red ON
                ew_light = 3'b001;  // EW Green ON
            end
            
            EW_YELLOW: begin
                ns_light = 3'b100;  // NS Red ON
                ew_light = 3'b010;  // EW Yellow ON
            end
            
            default: begin
                ns_light = 3'b100;  // NS Red ON (safe state)
                ew_light = 3'b100;  // EW Red ON (safe state)
            end
        endcase
    end

endmodule

// Testbench for the traffic light controller
module traffic_light_tb;
    reg clk;
    reg reset;
    reg pedestrian_request;
    wire [2:0] ns_light;
    wire [2:0] ew_light;
    
    // Instantiate the traffic light controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .pedestrian_request(pedestrian_request),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 100MHz clock (5ns period)
    end
    
    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        pedestrian_request = 0;
        #50;
        reset = 0;
        
        // Normal operation
        #10000000;  // Wait for a while
        
        // Test pedestrian request
        pedestrian_request = 1;
        #100000;
        pedestrian_request = 0;
        
        // Continue simulation
        #20000000;
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time=%0t, NS_Light=%b, EW_Light=%b, State=%s", 
                 $time, ns_light, ew_light, 
                 uut.current_state.name);
    end
    
endmodule