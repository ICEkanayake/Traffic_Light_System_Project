module assignment_3(
    input logic clk, timer_done, traffic_B, rstn,
    output logic red_light_A, amber_light_A, green_light_A,
    output logic red_light_B, amber_light_B, green_light_B,
    output logic amber_timer_en
);

    enum logic [1:0] { F0, F1, F2, F3 } state, next_state;

    // Next State Logic
    always_comb begin
        case(state)
            F0: next_state = traffic_B ? F1 : F0;
            F1: next_state = timer_done ? F2 : F1;
            F2: next_state = !traffic_B ? F3 : F2;
            F3: next_state = timer_done ? F0 : F3;
            default: next_state = F0;
        endcase
    end

    // State Register
    always_ff @(posedge clk or negedge rstn) begin
        if (!rstn)
            state <= F0;
        else
            state <= next_state;
    end

    // Output Logic
    always_comb begin
        // Default values
        amber_timer_en = 1'b0;
        red_light_A    = 1'b0;
        amber_light_A  = 1'b0;
        green_light_A  = 1'b0;
        red_light_B    = 1'b0;
        amber_light_B  = 1'b0;
        green_light_B  = 1'b0;

        case(state)
            F0: begin                     // A Green, B Red
               red_light_A = 0; amber_light_A = 0; green_light_A = 1;
					red_light_B = 1; amber_light_B = 0; green_light_B = 0;
					amber_timer_en = 0;
            end

            F1: begin                     // A Amber, B Red
               red_light_A = 0; amber_light_A = 1; green_light_A = 0;
					red_light_B = 1; amber_light_B = 0; green_light_B = 0;
					amber_timer_en = 1;
            end

            F2: begin                     // A Red, B Green
               red_light_A = 1; amber_light_A = 0; green_light_A = 0;
					red_light_B = 0; amber_light_B = 0; green_light_B = 1;
					amber_timer_en = 0;
            end

            F3: begin                     // A Red, B Amber
               red_light_A = 1; amber_light_A = 0; green_light_A = 0;
					red_light_B = 0; amber_light_B = 1; green_light_B = 0;
					amber_timer_en = 1;
            end
        endcase
    end

endmodule
