module tb_async_up_counter;
  reg CLK;
  reg RESET;
  wire [3:0] Q;
  // Instantiate DUT
  async_up_counter DUT (
       .CLK(CLK),
       .RESET(RESET),
       .Q(Q)
  );
  // Clock generation
  initial begin
       CLK = 1'b0;
  forever #5 CLK = ~CLK;
end
// VCD generation
initial begin
  $dumpfile("async_up_counter.vcd");
  $dumpvars(0, tb_async_up_counter);
end
// Test sequence
initial begin
  // Apply reset
  RESET = 1'b1;
  #10;
  // Release reset
  RESET = 1'b0;
  // Allow counter to count
  #160;
  $finish;
end
// Display values
initial begin
  $monitor("Time = %0t | CLK = %b | RESET = %b | Q = %b",
         $time, CLK, RESET, Q);
end
endmodule
