`timescale 1ns/1ps

module pwm_generator (
    input  wire       clk,
    input  wire       reset,
    input  wire [7:0] duty_cycle,
    output reg        pwm_out
);

    reg [7:0] counter;

    always @(posedge clk) begin
        if (reset) begin
            counter <= 8'd0;
            pwm_out <= 1'b0;
        end
        else begin
            counter <= counter + 8'd1;

            // Generate PWM output
            if (duty_cycle == 8'd0)
                pwm_out <= 1'b0;
            else if (duty_cycle == 8'd255)
                pwm_out <= 1'b1;
            else if (counter < duty_cycle)
                pwm_out <= 1'b1;
            else
                pwm_out <= 1'b0;
        end
    end

endmodule