module traffic_light_tb;
reg CLK;
reg RESET;
wire RED;
wire GREEN;
wire YELLOW;
// Instantiate DUT
traffic_light DUT (
     .CLK(CLK),
     .RESET(RESET),
     .RED(RED),
     .GREEN(GREEN),
     .YELLOW(YELLOW)
);
// Clock generation
initial begin
     CLK = 0;
     forever
       #5 CLK = ~CLK;
end
// Monitor
initial begin
     $monitor(
       "Time=%0t | RESET=%b | RED=%b | GREEN=%b | YELLOW=%b",
       $time,
        RESET,
        RED,
        GREEN,
        YELLOW
    );
end
// Test sequence
initial begin
   // Generate VCD
   $dumpfile("traffic_light.vcd");
   $dumpvars(0, traffic_light_tb);
   // Reset
   RESET = 1;
   #10;
   RESET = 0;
   // Allow controller to run
   #100;
   $finish;
end
endmodule
