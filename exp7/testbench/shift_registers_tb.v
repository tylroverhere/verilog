module shift_registers_tb;
reg CLK;
reg RESET;
reg SI;
reg LOAD;
reg [3:0] P;
wire SISO_OUT;
wire [3:0] SIPO_OUT;
wire PISO_OUT;
wire [3:0] PIPO_OUT;
siso S1 (
     .CLK(CLK),
     .RESET(RESET),
     .SI(SI),
     .SO(SISO_OUT)
);
sipo S2 (
     .CLK(CLK),
     .RESET(RESET),
     .SI(SI),
     .Q(SIPO_OUT)
);
piso S3 (
     .CLK(CLK),
     .RESET(RESET),
     .LOAD(LOAD),
     .P(P),
     .SO(PISO_OUT)
);
pipo S4 (
     .CLK(CLK),
     .RESET(RESET),
     .P(P),
     .Q(PIPO_OUT)
);
// Clock generation
initial begin
     CLK = 0;
     forever #5 CLK = ~CLK;
end
initial begin
     $dumpfile("shift_registers.vcd");
     $dumpvars(0, shift_registers_tb);
     RESET = 1;
     SI = 0;
     LOAD = 0;
     P = 4'b0000;
     #10;
     RESET = 0;
     // Serial data: 1 0 1 1
     SI = 1;
     #10;
     SI = 0;
     #10;
  SI = 1;
  #10;
  SI = 1;
  #10;
  // Parallel loading for PISO
  P = 4'b1011;
  LOAD = 1;
  #10;
  // Shift the loaded data
  LOAD = 0;
  #40;
  $finish;
end
endmodule
