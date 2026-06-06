// the inp_clk is the clock given by the fpga device
// reset pin will activate after the duty cycle is completed.
// let say we have to create a pulse with 40 1 and 60 0 then we will give output 1 till 40 percent of duty cycles are done and then 0.
// let say we want the signal to repeat at the frequency of 5M hz and inout clock works with 10nano seconds
// 1/5000000 == 2 * 10 ^ -7
// so input clcok will have to do 20 revolutions. for 40 percent ham 8 duty cycle tak on then for the other 12 off
// duty_cycleek register hai jismein hum store kar rahe hai ki kitna bar cycles run hui hai
// humara circuit sequential circuit hai jisme always block use kiya hai humne
// always block mein wires assign nahi hote hain isliye output ek register mein jayega
// yeh ek sequential circuit hai isliye humne = ki jagah <= use kiya kyunki kum values ko change ya assign kar rahe hai har clock pulse ke sath


module pwm_generator (
    input wire clk,
    reset,
    output reg pwm_out
);

reg [4:0] duty_cycle;

always @(posedge clk)
begin
    if(reset)
    begin
        duty_cycle <= 0;
        pwm_out = 1'b0;
    end
    else
    begin
        if(duty_cycle < 20)
        begin
            if(duty_cycle < 8)
            begin
                pwm_out <= 1'b1;
            end
            else
            begin
                pwm_out <= 1'b0;
            end
            duty_cycle <= duty_cycle + 1;
        end
        else
        begin
            duty_cycle <= 0;
        end
    end
end

endmodule
