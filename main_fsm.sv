module main_fsm(
    input logic clk,
    input logic reset,
    input logic enable,
    input logic [9:0] duration_state1,
    input logic [9:0] duration_state2,
    input logic [9:0] duration_state3,
    output logic done,
    output logic irrigation_active,
    output logic ventilation_active
);

    typedef enum logic [2:0] {
        IDLE,
        STATE1,
        STATE2,
        STATE3,
        END
    } state_t;
    
    state_t current_state, next_state;
    logic [9:0] counter;
    logic [9:0] current_duration;

    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= IDLE;
            counter <= 0;
        end else begin
            current_state <= next_state;
            
            if (current_state != next_state) begin
                counter <= 0;
            end else if (current_state != IDLE && current_state != END) begin
                counter <= counter + 1;
            end
        end
    end

    always_comb begin
        case (current_state)
            STATE1: current_duration = duration_state1;
            STATE2: current_duration = duration_state2;
            STATE3: current_duration = duration_state3;
            default: current_duration = 0;
        endcase
    end

    always_comb begin
        next_state = current_state;
        
        case (current_state)
            IDLE: begin
                if (enable)
                    next_state = STATE1;
            end
            
            STATE1: begin
                if (counter >= current_duration - 1)
                    next_state = STATE2;
            end
            
            STATE2: begin
                if (counter >= current_duration - 1)
                    next_state = STATE3;
            end
            
            STATE3: begin
                if (counter >= current_duration - 1)
                    next_state = END;
            end
            
            END: begin
                if (!enable)
                    next_state = IDLE;
            end
        endcase
    end

    always_comb begin
        done = 0;
        irrigation_active = 0;
        ventilation_active = 0;
        
        case (current_state)
            IDLE: begin
                done = 0;
                irrigation_active = 0;
                ventilation_active = 0;
            end
            
            STATE1: begin
                done = 0;
                irrigation_active = 1;
                ventilation_active = 0;
            end
            
            STATE2: begin
                done = 0;
                irrigation_active = 0;
                ventilation_active = 0;
            end
            
            STATE3: begin
                done = 0;
                irrigation_active = 0;
                ventilation_active = 1;
            end
            
            END: begin
                done = 1;
                irrigation_active = 0;
                ventilation_active = 0;
            end
        endcase
    end

endmodule