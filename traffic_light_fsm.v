// Traffic Light Controller using Finite State Machine
// Controls traffic lights for main road and side road
// States: Main Green, Main Yellow, Side Green, Side Yellow

module traffic_light_controller (
    input wire clk,
    input wire reset,
    output reg [2:0] main_light,    // Red(2), Yellow(1), Green(0)
    output reg [2:0] side_light     // Red(2), Yellow(1), Green(0)
);

    // Define states
    parameter MAIN_GREEN = 3'b000;
    parameter MAIN_YELLOW = 3'b001;
    parameter SIDE_GREEN = 3'b010;
    parameter SIDE_YELLOW = 3'b011;
    parameter MAX_STATE = 3'b100;

    reg [2:0] current_state, next_state;

    // Clock divider to slow down state transitions
    reg [23:0] counter;
    parameter COUNT_MAX = 24'd25000000; // For 1 second at 25MHz clock
    
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            counter <= 24'd0;
        end
        else begin
            if (counter < COUNT_MAX) 
                counter <= counter + 1'b1;
            else
                counter <= 24'd0;
        end
    end

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= MAIN_GREEN;
        end
        else if (counter == COUNT_MAX) begin // Transition on counter overflow
            current_state <= next_state;
        end
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            MAIN_GREEN: next_state = (counter == COUNT_MAX) ? MAIN_YELLOW : MAIN_GREEN;
            MAIN_YELLOW: next_state = (counter == COUNT_MAX) ? SIDE_GREEN : MAIN_YELLOW;
            SIDE_GREEN: next_state = (counter == COUNT_MAX) ? SIDE_YELLOW : SIDE_GREEN;
            SIDE_YELLOW: next_state = (counter == COUNT_MAX) ? MAIN_GREEN : SIDE_YELLOW;
            default: next_state = MAIN_GREEN;
        endcase
    end

    // Output logic
    always @(*) begin
        case (current_state)
            MAIN_GREEN: begin
                main_light = 3'b001;  // Main Green
                side_light = 3'b100;  // Side Red
            end
            MAIN_YELLOW: begin
                main_light = 3'b010;  // Main Yellow
                side_light = 3'b100;  // Side Red
            end
            SIDE_GREEN: begin
                main_light = 3'b100;  // Main Red
                side_light = 3'b001;  // Side Green
            end
            SIDE_YELLOW: begin
                main_light = 3'b100;  // Main Red
                side_light = 3'b010;  // Side Yellow
            end
            default: begin
                main_light = 3'b100;  // Main Red
                side_light = 3'b100;  // Side Red (safe state)
            end
        endcase
    end

endmodule