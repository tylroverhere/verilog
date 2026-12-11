module pwm_generator_tb;
reg CLK;
reg RESET;
reg [3:0] DUTY;
wire PWM;
// Instantiate DUT
pwm_generator DUT (
  .CLK(CLK),
  .RESET(RESET),
  .DUTY(DUTY),
);
    .PWM(PWM)
// Clock generation
initial begin
     CLK = 0;
     forever
          #5 CLK = ~CLK;
end
initial begin
     $monitor(
          "Time=%0t | RESET=%b | DUTY=%d | PWM=%b",
          $time,
          RESET,
          DUTY,
          PWM
     );
end
initial begin
     $dumpfile("pwm.vcd");
     $dumpvars(0, pwm_generator_tb);
     RESET = 1;
     DUTY = 4'd4;
   #10;
   RESET = 0;
   // 25% duty cycle
   DUTY = 4'd4;
   #160;
   // 50% duty cycle
   DUTY = 4'd8;
   #160;
   // 75% duty cycle
   DUTY = 4'd12;
   #160;
   $finish;
 end
 endmodule
