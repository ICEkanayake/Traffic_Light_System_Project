module tb_traffic_system;

    // Inputs
    logic clk;
    logic rstn;
    logic traffic_B;

    // Outputs
    logic red_light_A, amber_light_A, green_light_A;
    logic red_light_B, amber_light_B, green_light_B;

    // Instantiate Top Module
    traffic_system uut (
        .clk(clk),
        .rstn(rstn),
        .traffic_B(traffic_B),
        .red_light_A(red_light_A),
        .amber_light_A(amber_light_A),
        .green_light_A(green_light_A),
        .red_light_B(red_light_B),
        .amber_light_B(amber_light_B),
        .green_light_B(green_light_B)
    );

    // Clock Generation - 100ms period
    always #5 clk = ~clk;        // 10ns period in simulation

    initial begin
        clk = 0;
        rstn = 0;
        traffic_B = 0;

        $display("=== Assignment 4 - Traffic Light System Simulation Started ===");
        $display("Clock period = 100ms in real hardware | 10ns in simulation");

        // Reset
        repeat(5) @(posedge clk);
        rstn = 1;
        $display("Reset Released at %0t ns", $time);

        repeat(10) @(posedge clk);

        // Test Sequence
        $display("\n--- Test 1: No traffic on Road B (A stays Green) ---");
        traffic_B = 0;
        repeat(150) @(posedge clk);

        $display("\n--- Test 2: Traffic appears on Road B ---");
        traffic_B = 1;
        repeat(800) @(posedge clk);

        $display("\n--- Test 3: Traffic on Road B cleared ---");
        traffic_B = 0;
        repeat(800) @(posedge clk);

        $display("\n=== Simulation Completed Successfully ===");
        $finish;
    end

    initial begin
        $monitor("T=%0t | TB=%b | State=%0d | en=%b | done=%b | A(R A G)=%b%b%b | B(R A G)=%b%b%b",
                 $time, traffic_B, uut.fsm.state,
                 uut.fsm.amber_timer_en, uut.timer.timer_done,
                 red_light_A, amber_light_A, green_light_A,
                 red_light_B, amber_light_B, green_light_B);
    end

    initial begin
        $dumpfile("assignment4_traffic.vcd");
        $dumpvars(0, tb_traffic_system);
    end

endmodule