module timer_7_5sec (
    input logic clk,
    input logic rstn,
    input logic enable,
    output logic timer_done
);

    logic [2:0] half_sec_counter;  // counts 4 down to 0 (500ms)
    logic [3:0] sec_counter;        // counts 14 down to 0 (7.5s total)

    always_ff @(posedge clk or negedge rstn) begin
        if (!rstn) begin
            half_sec_counter <= 4;
            sec_counter <= 14;
            timer_done <= 0;
        end else if (enable && !timer_done) begin
            if (half_sec_counter == 0) begin
                half_sec_counter <= 4;
                if (sec_counter == 0) begin
                    timer_done <= 1;
                end else begin
                    sec_counter <= sec_counter - 1;
                end
            end else begin
                half_sec_counter <= half_sec_counter - 1;
            end
        end
    end

endmodule