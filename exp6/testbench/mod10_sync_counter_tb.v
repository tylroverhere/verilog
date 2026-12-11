module tb_mod10_sync_counter;
  reg CLK;
  reg RESET;
  wire [3:0] Q;
  // Instantiate DUT
  mod10_sync_counter DUT (
    .CLK(CLK),
    .RESET(RESET),
);
    .Q(Q)
// Clock generation
initial begin
    CLK = 1'b0;
    forever #5 CLK = ~CLK;
end
// VCD generation
initial begin
    $dumpfile("mod10_sync_counter.vcd");
    $dumpvars(0, tb_mod10_sync_counter);
end
// Test sequence
initial begin
    // Apply reset
    RESET = 1'b1;
    #10;
    // Release reset
    RESET = 1'b0;
    // Allow counter to count
    #120;
    $finish;
end
// Display output
  initial begin
    $monitor("Time=%0t | CLK=%b | RESET=%b | Q=%b",
          $time, CLK, RESET, Q);
  end
endmodule
