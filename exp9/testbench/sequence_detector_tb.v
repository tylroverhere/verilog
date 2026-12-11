module sequence_detector_tb;
reg CLK;
reg RESET;
reg X;
// Mealy outputs
wire Z_MEALY;
wire [1:0] STATE_MEALY;
// Moore outputs
wire Z_MOORE;
wire [2:0] STATE_MOORE;
// -----------------------------------------------
// Instantiate Mealy Sequence Detector
// -----------------------------------------------
mealy_1011 MEALY_DUT (
     .CLK(CLK),
     .RESET(RESET),
     .X(X),
     .Z(Z_MEALY),
     .STATE(STATE_MEALY)
);
// -----------------------------------------------
// Instantiate Moore Sequence Detector
// -----------------------------------------------
moore_1011 MOORE_DUT (
     .CLK(CLK),
     .RESET(RESET),
     .X(X),
     .Z(Z_MOORE),
     .STATE(STATE_MOORE)
);
// -----------------------------------------------
// Clock Generation
// -----------------------------------------------
initial begin
     CLK = 0;
     forever
       #5 CLK = ~CLK;
end
// -----------------------------------------------
// Monitor
// -----------------------------------------------
initial begin
     $monitor(
        "Time=%0t | X=%b | Mealy_State=%b | Mealy_Z=%b | Moore_State=%b |
Moore_Z=%b",
        $time,
        X,
        STATE_MEALY,
        Z_MEALY,
        STATE_MOORE,
        Z_MOORE
   );
end
// -----------------------------------------------
// Test Sequence
// -----------------------------------------------
initial begin
   // Generate waveform file
   $dumpfile("sequence_detector.vcd");
   $dumpvars(0, sequence_detector_tb);
   // ----------------------------
   // Reset
   // ----------------------------
   RESET = 1;
   X = 0;
#10;
RESET = 0;
// ----------------------------
// Input sequence = 1011011
// ----------------------------
X = 1;
#10;
X = 0;
#10;
X = 1;
#10;
X = 1;
#10;
X = 0;
#10;
X = 1;
#10;
X = 1;
#10;
   // ----------------------------
   // End simulation
   // ----------------------------
   $finish;
 end
 endmodule
