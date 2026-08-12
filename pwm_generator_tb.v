`timescale 1ns/1ps

module pwm_generator_tb;

    reg        clk;
    reg        reset;
    reg [7:0]  duty_cycle;
    wire       pwm_out;

    // Instantiate PWM generator
    pwm_generator uut (
        .clk        (clk),
        .reset      (reset),
        .duty_cycle (duty_cycle),
        .pwm_out    (pwm_out)
    );

    // Clock generation
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    // VCD waveform generation
    initial begin
        $dumpfile("pwm.vcd");
        $dumpvars(0, pwm_generator_tb);
    end

    // Test sequence
    initial begin

        $display("======================================");
        $display("       PWM GENERATOR TESTBENCH        ");
        $display("======================================");

        // Reset
        reset = 1'b1;
        duty_cycle = 8'd0;

        #20;

        reset = 1'b0;

        // --------------------------------
        // Test 0% duty cycle
        // --------------------------------
        duty_cycle = 8'd0;
        $display("Testing 0%% duty cycle");
        #2560;

        // --------------------------------
        // Test 25% duty cycle
        // --------------------------------
        duty_cycle = 8'd64;
        $display("Testing 25%% duty cycle");
        #2560;

        // --------------------------------
        // Test 50% duty cycle
        // --------------------------------
        duty_cycle = 8'd128;
        $display("Testing 50%% duty cycle");
        #2560;

        // --------------------------------
        // Test 75% duty cycle
        // --------------------------------
        duty_cycle = 8'd192;
        $display("Testing 75%% duty cycle");
        #2560;

        // --------------------------------
        // Test 100% duty cycle
        // --------------------------------
        duty_cycle = 8'd255;
        $display("Testing 100%% duty cycle");
        #2560;

        $display("======================================");
        $display("       SIMULATION COMPLETED           ");
        $display("======================================");

        $finish;
    end

    // Monitor signals
    initial begin
        $monitor("Time=%0t | Reset=%b | Duty=%d | Counter=%d | PWM=%b",
                 $time, reset, duty_cycle, uut.counter, pwm_out);
    end

endmodule