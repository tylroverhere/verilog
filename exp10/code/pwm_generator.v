module pwm_generator(
   input CLK,
   input RESET,
   input [3:0] DUTY,
   output reg PWM
);
reg [3:0] COUNT;
always @(posedge CLK) begin
  if (RESET)
     COUNT <= 4'b0000;
  else if (COUNT == 4'b1111)
     COUNT <= 4'b0000;
  else
     COUNT <= COUNT + 1'b1;
end
always @(*) begin
  if (COUNT < DUTY)
     PWM = 1'b1;
  else
     PWM = 1'b0;
end
endmodule
