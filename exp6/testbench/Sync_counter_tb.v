module tb_up_down_counter;
  reg CLK;
  reg UP;
  reg DOWN;
  wire [3:0] Q;
  // Instantiate the Design Under Test (DUT)
  up_down_counter DUT (
       .CLK(CLK),
       .UP(UP),
       .DOWN(DOWN),
       .Q(Q)
  );
// -------------------------------
// Clock Generation
// 10 ns clock period
// -------------------------------
initial begin
  CLK = 1'b0;
  forever #5 CLK = ~CLK;
end
// -------------------------------
// VCD File Generation
// -------------------------------
initial begin
  $dumpfile("up_down_counter.vcd");
  $dumpvars(0, tb_up_down_counter);
end
// -------------------------------
// Test Sequence
// -------------------------------
initial begin
  // Initial values
  UP = 1'b0;
  DOWN = 1'b0;
  // Initialize counter to 0000
  DUT.Q = 4'b0000;
  // Display values during simulation
  $monitor("Time = %0t | CLK = %b | UP = %b | DOWN = %b | Q = %b",
         $time, CLK, UP, DOWN, Q);
  // -------------------------------
  // Test 1: UP Counting
  // -------------------------------
  #10;
  UP = 1'b1;
  DOWN = 1'b0;
  #80;
  // -------------------------------
  // Test 2: DOWN Counting
  // -------------------------------
  UP = 1'b0;
  DOWN = 1'b1;
  #80;
  // -------------------------------
  // Test 3: HOLD
  // -------------------------------
  UP = 1'b0;
  DOWN = 1'b0;
  #30;
  // End simulation
  $finish;
end
endmodule
