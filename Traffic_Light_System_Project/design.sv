module traffic_system (
    input logic clk,
    input logic rstn,
    input logic traffic_B,
    output logic red_light_A, amber_light_A, green_light_A,
    output logic red_light_B, amber_light_B, green_light_B
);

    logic amber_timer_en;
    logic timer_done;

    // Traffic light FSM from Assignment 3
    asignment_3 fsm (
        .clk(clk),
        .timer_done(timer_done),
        .traffic_B(traffic_B),
        .rstn(rstn),
        .red_light_A(red_light_A),
        .amber_light_A(amber_light_A),
        .green_light_A(green_light_A),
        .red_light_B(red_light_B),
        .amber_light_B(amber_light_B),
        .green_light_B(green_light_B),
        .amber_timer_en(amber_timer_en)
    );

    // 7.5 second nested down counter timer
    timer_7_5sec timer (
        .clk(clk),
        .rstn(rstn),
        .enable(amber_timer_en),
        .timer_done(timer_done)
    );

endmodule