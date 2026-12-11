EXPERIMENT 1: Introduction to HDL Programming and Simulation: Design,
develop, and verify basic logic gates (AND, OR, NOT, NAND, NOR, XOR)
using Verilog/VHDL.
basic_gates.v
 module basic_gates (
      input A,
      input B,
      output AND_OUT,
      output OR_OUT,
      output NOT_OUT,
      output NAND_OUT,
      output NOR_OUT,
      output XOR_OUT,
      output XNOR_OUT
 );
 assign AND_OUT = A & B;
 assign OR_OUT = A | B;
 assign NOT_OUT = ~A;
 assign NAND_OUT = ~(A & B);
 assign NOR_OUT = ~(A | B);
 assign XOR_OUT = A ^ B;
 assign XNOR_OUT = ~(A ^ B);
 endmodule
basic_gates_tb.v
 module basic_gates_tb;
 reg A, B;
 wire AND_OUT;
 wire OR_OUT;
 wire NOT_OUT;
 wire NAND_OUT;
 wire NOR_OUT;
 wire XOR_OUT;
 wire XNOR_OUT;
 basic_gates uut (
   .A(A),
   .B(B),
   .AND_OUT(AND_OUT),
     .OR_OUT(OR_OUT),
     .NOT_OUT(NOT_OUT),
     .NAND_OUT(NAND_OUT),
     .NOR_OUT(NOR_OUT),
     .XOR_OUT(XOR_OUT),
     .XNOR_OUT(XNOR_OUT)
);
initial begin
     $dumpfile("basic_gates.vcd");
     $dumpvars(0, basic_gates_tb);
     $display("A B | AND OR NOT NAND NOR XOR XNOR");
     $monitor("%b %b | %b %b %b       %b   %b %b   %b",
            A, B, AND_OUT, OR_OUT, NOT_OUT,
            NAND_OUT, NOR_OUT, XOR_OUT, XNOR_OUT);
     A = 0; B = 0;
     #10;
     A = 0; B = 1;
     #10;
     A = 1; B = 0;
     #10;
     A = 1; B = 1;
     #10;
     $finish;
end
endmodule
Terminal commands
iverilog -o basic_gates basic_gates.v basic_gates_tb.v
vvp basic_gates
gtkwave basic_gates.vcd
EXPERIMENT 2: Design and implement Half Adder and Full Adder using
behavioral, dataflow, and structural modeling styles in Verilog/VHDL.
Develop testbenches, verify functionality through timing diagrams, and
perform synthesis.
half_adder_dataflow.v
 module half_adder_dataflow(
      input A,
      input B,
      output Sum,
      output Carry
 );
 assign Sum = A ^ B;
 assign Carry = A & B;
 endmodule
half_adder_behavioral.v
 module half_adder_behavioral(
      input A,
      input B,
      output reg Sum,
      output reg Carry
 );
 always @(*) begin
      Sum = A ^ B;
      Carry = A & B;
 end
 endmodule
half_adder_structural.v
 module half_adder_structural(
      input A,
      input B,
      output Sum,
      output Carry
 );
 xor (Sum, A, B);
 and (Carry, A, B);
 endmodule
half_adder_tb.v
 module half_adder_tb;
 reg A, B;
 wire Sum_D, Carry_D;
 wire Sum_B, Carry_B;
wire Sum_S, Carry_S;
// Dataflow model
half_adder_dataflow D1 (
     .A(A),
     .B(B),
     .Sum(Sum_D),
     .Carry(Carry_D)
);
// Behavioral model
half_adder_behavioral B1 (
     .A(A),
     .B(B),
     .Sum(Sum_B),
     .Carry(Carry_B)
);
// Structural model
half_adder_structural S1 (
     .A(A),
     .B(B),
     .Sum(Sum_S),
     .Carry(Carry_S)
);
initial begin
     $dumpfile("half_adder.vcd");
     $dumpvars(0, half_adder_tb);
     $display("A B | Dataflow | Behavioral | Structural");
     $display("   |SC     |SC       | S C");
     $monitor("%b %b | %b %b        | %b %b       | %b %b",
             A, B,
             Sum_D, Carry_D,
             Sum_B, Carry_B,
             Sum_S, Carry_S);
     A = 0; B = 0; #10;
     A = 0; B = 1; #10;
     A = 1; B = 0; #10;
     A = 1; B = 1; #10;
 end
     $finish;
 endmodule
full_adder_dataflow.v
 module full_adder_dataflow(
      input A,
      input B,
      input Cin,
      output Sum,
      output Cout
 );
 assign Sum = A ^ B ^ Cin;
 assign Cout = (A & B) | (B & Cin) | (A & Cin);
 endmodule
full_adder_behavioral.v
 module full_adder_behavioral(
      input A,
      input B,
      input Cin,
      output reg Sum,
      output reg Cout
 );
 always @(*) begin
      {Cout, Sum} = A + B + Cin;
 end
 endmodule
full_adder_structural.v
 module full_adder_structural(
      input A,
      input B,
      input Cin,
      output Sum,
      output Cout
 );
 wire S1;
 wire C1;
 wire C2;
 xor (S1, A, B);
 and (C1, A, B);
 xor (Sum, S1, Cin);
 and (C2, S1, Cin);
 or (Cout, C1, C2);
 endmodule
full_adder_tb.v
 module full_adder_tb;
 reg A, B, Cin;
 wire Sum_D, Cout_D;
 wire Sum_B, Cout_B;
 wire Sum_S, Cout_S;
 // Dataflow
 full_adder_dataflow D1 (
      .A(A),
      .B(B),
      .Cin(Cin),
      .Sum(Sum_D),
      .Cout(Cout_D)
 );
 // Behavioral
 full_adder_behavioral B1 (
      .A(A),
      .B(B),
     .Cin(Cin),
     .Sum(Sum_B),
     .Cout(Cout_B)
);
// Structural
full_adder_structural S1 (
     .A(A),
     .B(B),
     .Cin(Cin),
     .Sum(Sum_S),
     .Cout(Cout_S)
);
initial begin
     $dumpfile("full_adder.vcd");
     $dumpvars(0, full_adder_tb);
     $display("A B Cin | Dataflow | Behavioral | Structural");
     $display("      | S Cout | S Cout   | S Cout");
     $monitor("%b %b %b | %b %b          | %b %b       | %b %b",
          A, B, Cin,
          Sum_D, Cout_D,
          Sum_B, Cout_B,
          Sum_S, Cout_S);
     A=0; B=0; Cin=0; #10;
     A=0; B=0; Cin=1; #10;
     A=0; B=1; Cin=0; #10;
     A=0; B=1; Cin=1; #10;
     A=1; B=0; Cin=0; #10;
     A=1; B=0; Cin=1; #10;
     A=1; B=1; Cin=0; #10;
     A=1; B=1; Cin=1; #10;
     $finish;
 end
 endmodule
Terminal commands
iverilog -o half_adder half_adder_dataflow.v half_adder_behavioral.v half_adder_structural.v half_adder_tb.v
vvp half_adder
gtkwave half_adder.vcd
iverilog -o full_adder full_adder_dataflow.v full_adder_behavioral.v full_adder_structural.v full_adder_tb.v
vvp full_adder
gtkwave full_adder.vcd
EXPERIMENT 3: Design and verify Multiplexer (2:1, 4:1) and Demultiplexer
circuits using Verilog/VHDL. Create testbenches, analyze simulation
waveforms, and synthesize the designs.
mux2to1.v
 module mux2to1(
      input I0,
      input I1,
      input S,
      output Y
 );
 assign Y = (~S & I0) | (S & I1);
 endmodule
mux2to1_tb.v
 module mux2to1_tb;
 reg I0, I1, S;
 wire Y;
 mux2to1 uut (
      .I0(I0),
      .I1(I1),
      .S(S),
      .Y(Y)
 );
 initial begin
      $dumpfile("mux2to1.vcd");
      $dumpvars(0, mux2to1_tb);
      $display("I0 I1 S | Y");
      $monitor("%b %b %b | %b", I0, I1, S, Y);
      I0=0; I1=1; S=0; #10;
      I0=0; I1=1; S=1; #10;
      I0=1; I1=0; S=0; #10;
      I0=1; I1=0; S=1; #10;
      $finish;
 end
 endmodule
mux4to1.v
 module mux4to1(
   input I0,
   input I1,
   input I2,
   input I3,
   input S1,
   input S0,
   output reg Y
 );
 always @(*) begin
      case ({S1,S0})
        2'b00: Y = I0;
        2'b01: Y = I1;
        2'b10: Y = I2;
        2'b11: Y = I3;
      endcase
 end
 endmodule
mux4to1_tb.v
 module mux4to1_tb;
 reg I0, I1, I2, I3;
reg S1, S0;
wire Y;
mux4to1 uut (
     .I0(I0),
     .I1(I1),
     .I2(I2),
     .I3(I3),
     .S1(S1),
     .S0(S0),
     .Y(Y)
);
initial begin
     $dumpfile("mux4to1.vcd");
     $dumpvars(0, mux4to1_tb);
     $display("S1 S0 | I0 I1 I2 I3 | Y");
     $monitor("%b %b | %b %b %b %b | %b",
             S1, S0, I0, I1, I2, I3, Y);
     // Assign data inputs
     I0 = 0;
     I1 = 1;
     I2 = 0;
     I3 = 1;
     S1=0; S0=0; #10;
end
     S1=0; S0=1; #10;
     S1=1; S0=0; #10;
     S1=1; S0=1; #10;
     $finish;
endmodule
demux1to2.v
 module demux1to2(
      input D,
      input S,
      output Y0,
      output Y1
 );
 assign Y0 = D & ~S;
 assign Y1 = D & S;
 endmodule
demux1to2_tb.v
 module demux1to2_tb;
 reg D, S;
 wire Y0, Y1;
 demux1to2 uut (
      .D(D),
      .S(S),
      .Y0(Y0),
      .Y1(Y1)
 );
 initial begin
      $dumpfile("demux1to2.vcd");
      $dumpvars(0, demux1to2_tb);
      $display("D S | Y0 Y1");
      $monitor("%b %b | %b %b", D, S, Y0, Y1);
      D=0; S=0; #10;
      D=0; S=1; #10;
      D=1; S=0; #10;
   D=1; S=1; #10;
   $finish;
 end
 endmodule
demux1to4.v
 module demux1to4(
      input D,
      input S1,
      input S0,
      output reg Y0,
      output reg Y1,
      output reg Y2,
      output reg Y3
 );
always @(*) begin
// Default outputs
  Y0 = 0;
  Y1 = 0;
  Y2 = 0;
  Y3 = 0;
  case ({S1,S0})
      2'b00: Y0 = D;
      2'b01: Y1 = D;
      2'b10: Y2 = D;
      2'b11: Y3 = D;
  endcase
end
endmodule
demux1to4_tb.v
 module demux1to4_tb;
 reg D;
 reg S1, S0;
 wire Y0, Y1, Y2, Y3;
 demux1to4 uut (
      .D(D),
      .S1(S1),
      .S0(S0),
      .Y0(Y0),
      .Y1(Y1),
      .Y2(Y2),
      .Y3(Y3)
 );
 initial begin
      $dumpfile("demux1to4.vcd");
      $dumpvars(0, demux1to4_tb);
      $display("D S1 S0 | Y0 Y1 Y2 Y3");
      $monitor("%b %b %b | %b %b %b %b",
             D, S1, S0, Y0, Y1, Y2, Y3);
      // Keep data input HIGH
      D = 1;
      S1=0; S0=0; #10;
      S1=0; S0=1; #10;
      S1=1; S0=0; #10;
      S1=1; S0=1; #10;
      // Check D = 0
      D=0;
   S1=0; S0=0; #10;
   S1=0; S0=1; #10;
   S1=1; S0=0; #10;
   S1=1; S0=1; #10;
   $finish;
 end
 endmodule
Terminal commands
iverilog -o mux2to1 mux2to1.v mux2to1_tb.v
vvp mux2to1
gtkwave mux2to1.vcd
iverilog -o mux4to1 mux4to1.v mux4to1_tb.v
vvp mux4to1
gtkwave mux4to1.vcd
iverilog -o demux1to2 demux1to2.v demux1to2_tb.v
vvp demux1to2
gtkwave demux1to2.vcd
iverilog -o demux1to4 demux1to4.v demux1to4_tb.v
vvp demux1to4
gtkwave demux1to4.vcd
EXPERIMENT 4: Design and implement Encoder (4:2) and Decoder (2:4)
circuits using Verilog/VHDL. Design testbenches for functional verification,
generate timing diagrams, and perform synthesis.
encoder4to2.v
 module encoder4to2(
      input D0,
      input D1,
      input D2,
      input D3,
      output Y1,
      output Y0
 );
 assign Y1 = D2 | D3;
 assign Y0 = D1 | D3;
 endmodule
encoder4to2_tb.v
 module encoder4to2_tb;
 reg D0, D1, D2, D3;
 wire Y1, Y0;
 encoder4to2 uut (
      .D0(D0),
      .D1(D1),
      .D2(D2),
      .D3(D3),
      .Y1(Y1),
      .Y0(Y0)
 );
 initial begin
      $dumpfile("encoder4to2.vcd");
      $dumpvars(0, encoder4to2_tb);
      $display("D3 D2 D1 D0 | Y1 Y0");
      $monitor("%b %b %b %b | %b %b",
           D3, D2, D1, D0, Y1, Y0);
     D3=0; D2=0; D1=0; D0=1; #10;
     D3=0; D2=0; D1=1; D0=0; #10;
     D3=0; D2=1; D1=0; D0=0; #10;
     D3=1; D2=0; D1=0; D0=0; #10;
     $finish;
 end
 endmodule
decoder2to4.v
 module decoder2to4(
      input A1,
      input A0,
      output Y0,
      output Y1,
      output Y2,
      output Y3
 );
 assign Y0 = ~A1 & ~A0;
 assign Y1 = ~A1 & A0;
 assign Y2 = A1 & ~A0;
 assign Y3 = A1 & A0;
 endmodule
decoder2to4_tb.v
 module decoder2to4_tb;
 reg A1, A0;
 wire Y0, Y1, Y2, Y3;
 decoder2to4 uut (
      .A1(A1),
      .A0(A0),
      .Y0(Y0),
      .Y1(Y1),
      .Y2(Y2),
      .Y3(Y3)
 );
 initial begin
 $dumpfile("decoder2to4.vcd");
      $dumpvars(0, decoder2to4_tb);
      $display("A1 A0 | Y0 Y1 Y2 Y3");
      $monitor("%b %b | %b %b %b %b",
          A1, A0, Y0, Y1, Y2, Y3);
   A1=0; A0=0; #10;
   A1=0; A0=1; #10;
   A1=1; A0=0; #10;
   A1=1; A0=1; #10;
   $finish;
 end
 endmodule
Terminal commands
iverilog -o encoder encoder4to2.v encoder4to2_tb.v
vvp encoder
gtkwave encoder4to2.vcd
iverilog -o decoder decoder2to4.v decoder2to4_tb.v
vvp decoder
gtkwave decoder2to4.vcd
EXPERIMENT 5: Design and simulate SR, JK, D, and T Flip-Flops using
Verilog/VHDL. Create testbenches to verify characteristic behavior through
timing waveforms and perform synthesis.
flipflops.v
 module sr_ff(
      input S, R, CLK, RESET,
      output reg Q
 );
 always @(posedge CLK) begin
      if (RESET)
        Q <= 0;
      else begin
        case ({S,R})
            2'b00: Q <= Q;
            2'b01: Q <= 0;
            2'b10: Q <= 1;
            2'b11: Q <= 1'bx;
        endcase
      end
 end
 endmodule
jk_ff
 module jk_ff(
     input J, K, CLK, RESET,
     output reg Q
);
always @(posedge CLK) begin
     if (RESET)
       Q <= 0;
     else begin
       case ({J,K})
            2'b00: Q <= Q;
            2'b01: Q <= 0;
            2'b10: Q <= 1;
            2'b11: Q <= ~Q;
       endcase
     end
end
endmodule
d_ff
module d_ff(
     input D, CLK, RESET,
     output reg Q
);
always @(posedge CLK) begin
     if (RESET)
       Q <= 0;
     else
       Q <= D;
end
endmodule
t_ff
 module t_ff(
      input T, CLK, RESET,
      output reg Q
 );
 always @(posedge CLK) begin
      if (RESET)
        Q <= 0;
      else if (T)
        Q <= ~Q;
      else
        Q <= Q;
 end
 endmodule
flipflops_tb.v
 module flipflops_tb;
 reg CLK, RESET;
 reg S, R, J, K, D, T;
 wire Q_SR, Q_JK, Q_D, Q_T;
 sr_ff SR1(S, R, CLK, RESET, Q_SR);
 jk_ff JK1(J, K, CLK, RESET, Q_JK);
 d_ff D1(D, CLK, RESET, Q_D);
 t_ff T1(T, CLK, RESET, Q_T);
 // Clock
 initial begin
      CLK = 0;
      forever #5 CLK = ~CLK;
end
initial begin
  $dumpfile("flipflops.vcd");
  $dumpvars(0, flipflops_tb);
  RESET=1;
  S=0; R=0;
  J=0; K=0;
  D=0; T=0;
#10 RESET=0;
  // Test 1
  S=1; R=0;
  J=1; K=0;
  D=1;
  T=1;
  #10;
  // Test 2
  S=0; R=0;
  J=0; K=0;
  D=0;
  T=0;
  #10;
  // Test 3
  S=0; R=1;
  J=0; K=1;
  D=1;
  T=1;
  #10;
   // Test JK toggle
   S=0; R=0;
   J=1; K=1;
   D=0;
   T=1;
   #20;
   $finish;
 end
 endmodule
Terminal commands
iverilog -o flipflops flipflops.v flipflops_tb.v
vvp flipflops
gtkwave flipflops.vcd
EXPERIMENT 6: Design and implement synchronous and asynchronous
counters (Up, Down, and Mod-N counters) using Verilog/VHDL. Verify
operation using testbenches and timing diagrams.
sync_counter.v
 module up_down_counter (
      input CLK,
      input UP,
      input DOWN,
      output reg [3:0] Q
 );
      reg [3:0] T;
 // T-input combinational logic
 always @(*) begin
   // LSB always toggles
   T[0] = UP | DOWN;
   // Toggle conditions for higher-order bits
   T[1] = (UP & Q[0]) |
        (DOWN & ~Q[0]);
   T[2] = (UP & Q[1] & Q[0]) |
        (DOWN & ~Q[1] & ~Q[0]);
   T[3] = (UP & Q[2] & Q[1] & Q[0]) |
        (DOWN & ~Q[2] & ~Q[1] & ~Q[0]);
 end
 // T flip-flops
 always @(posedge CLK) begin
   Q[0] <= Q[0] ^ T[0];
   Q[1] <= Q[1] ^ T[1];
   Q[2] <= Q[2] ^ T[2];
   Q[3] <= Q[3] ^ T[3];
 end
endmodule
Sync_counter_tb.v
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
async_up_counter.v
 module async_up_counter (
      input CLK,
      input RESET,
      output reg [3:0] Q
 );
      // T flip-flop 0
      // T = 1
      always @(negedge CLK or posedge RESET) begin
        if (RESET)
            Q[0] <= 1'b0;
        else
            Q[0] <= ~Q[0];
      end
      // T flip-flop 1
      // Q0 acts as the clock
      always @(negedge Q[0] or posedge RESET) begin
        if (RESET)
       Q[1] <= 1'b0;
   else
       Q[1] <= ~Q[1];
 end
 // T flip-flop 2
 // Q1 acts as the clock
 always @(negedge Q[1] or posedge RESET) begin
   if (RESET)
       Q[2] <= 1'b0;
   else
       Q[2] <= ~Q[2];
 end
 // T flip-flop 3
 // Q2 acts as the clock
 always @(negedge Q[2] or posedge RESET) begin
   if (RESET)
       Q[3] <= 1'b0;
   else
       Q[3] <= ~Q[3];
 end
endmodule
tb_async_up_counter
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
mod10_sync_counter.v
 module mod10_sync_counter (
      input CLK,
      input RESET,
      output reg [3:0] Q
 );
      reg [3:0] T;
      // T-input logic
      always @(*) begin
        // LSB
        T[0] = 1'b1;
        // Second bit
        T[1] = Q[0];
        // Third bit
        T[2] = Q[1] & Q[0];
        // Fourth bit
    T[3] = Q[2] & Q[1] & Q[0];
  end
  // Synchronous T flip-flops
  always @(posedge CLK) begin
    if (RESET)
        Q <= 4'b0000;
    // After 9 (1001), return to 0
    else if (Q == 4'b1001)
        Q <= 4'b0000;
    else begin
        Q[0] <= Q[0] ^ T[0];
        Q[1] <= Q[1] ^ T[1];
        Q[2] <= Q[2] ^ T[2];
        Q[3] <= Q[3] ^ T[3];
    end
  end
endmodule
tb_mod10_sync_counter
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
Terminal commands
iverilog -o mod10_counter mod10_sync_counter.v mod10_sync_counter_tb.v
vvp mod10_counter
gtkwave mod10_sync_counter.vcd
EXPERIMENT 7: Design and implement Shift Registers (SISO, SIPO, PISO,
PIPO) using Verilog/VHDL. Create testbenches to analyze data transfer
operations through waveforms and perform synthesis.
siso.v
 module siso(
      input CLK,
      input RESET,
      input SI,
      output SO
 );
 reg [3:0] Q;
 always @(posedge CLK) begin
      if (RESET)
          Q <= 4'b0000;
      else
        Q <= {Q[2:0], SI};
 end
 assign SO = Q[3];
 endmodule
sipo.v
 module sipo(
      input CLK,
      input RESET,
      input SI,
      output reg [3:0] Q
 );
 always @(posedge CLK) begin
      if (RESET)
        Q <= 4'b0000;
      else
        Q <= {Q[2:0], SI};
 end
 endmodule
piso.v
 module piso(
      input CLK,
      input RESET,
      input LOAD,
      input [3:0] P,
      output SO
 );
 reg [3:0] Q;
 always @(posedge CLK) begin
      if (RESET)
        Q <= 4'b0000;
      else if (LOAD)
        Q <= P;
      else
        Q <= {Q[2:0], 1'b0};
 end
 assign SO = Q[3];
 endmodule
pipo.v
 module pipo(
      input CLK,
      input RESET,
      input [3:0] P,
      output reg [3:0] Q
 );
 always @(posedge CLK) begin
   if (RESET)
       Q <= 4'b0000;
   else
       Q <= P;
 end
 endmodule
shift_registers_tb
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
Terminal commands
iverilog -o shiftreg siso.v sipo.v piso.v pipo.v shift_registers_tb.v
vvp shiftreg
gtkwave shift_registers.vcd
EXPERIMENT 8: Design and implement an Arithmetic Logic Unit (ALU)
capable of performing arithmetic and logical operations using
Verilog/VHDL. Develop comprehensive testbenches, verify outputs through
timing diagrams, and synthesize the design.
alu.v
 module alu(
      input [3:0] A,
      input [3:0] B,
      input [2:0] OP,
      output reg [3:0] Y,
      output reg       CARRY,
      output reg       ZERO
 );
 reg [4:0] TEMP;
 always @(*) begin
      // Default values
      Y     = 4'b0000;
      CARRY = 1'b0;
      TEMP = 5'b00000;
      case (OP)
          // ADD
          3'b000: begin
            TEMP = A + B;
            Y   = TEMP[3:0];
            CARRY = TEMP[4];
          end
          // SUBTRACT
          3'b001: begin
  Y = A - B;
  if (A < B)
      CARRY = 1'b1;
  else
      CARRY = 1'b0;
end
// AND
3'b010: begin
  Y = A & B;
end
// OR
3'b011: begin
  Y = A | B;
end
// XOR
3'b100: begin
  Y = A ^ B;
end
// NOT A
3'b101: begin
  Y = ~A;
end
// INCREMENT A
3'b110: begin
  TEMP = A + 1'b1;
        Y      = TEMP[3:0];
        CARRY = TEMP[4];
      end
      // DECREMENT A
      3'b111: begin
        Y = A - 1'b1;
        if (A == 0)
            CARRY = 1'b1;
        else
            CARRY = 1'b0;
      end
      default: begin
        Y      = 4'b0000;
        CARRY = 1'b0;
      end
 endcase
 // Zero flag
 if (Y == 4'b0000)
      ZERO = 1'b1;
 else
      ZERO = 1'b0;
end
endmodule
alu_tb
 module alu_tb;
 reg [3:0] A;
reg [3:0] B;
reg [2:0] OP;
wire [3:0] Y;
wire CARRY;
wire ZERO;
alu uut (
     .A(A),
     .B(B),
     .OP(OP),
     .Y(Y),
     .CARRY(CARRY),
     .ZERO(ZERO)
);
initial begin
     // Generate VCD file
     $dumpfile("alu.vcd");
     $dumpvars(0, alu_tb);
     $display("------------------------------------------------");
     $display(" A        B    OP       Y CARRY ZERO");
     $display("------------------------------------------------");
     $monitor("%b %b              %b       %b   %b        %b",
           A, B, OP, Y, CARRY, ZERO);
     // -------------------------------
     // ADDITION
// -------------------------------
A = 4'b0011;
B = 4'b0010;
OP = 3'b000;
#10;
A = 4'b1111;
B = 4'b0001;
OP = 3'b000;
#10;
// -------------------------------
// SUBTRACTION
// -------------------------------
A = 4'b1001;
B = 4'b0011;
OP = 3'b001;
#10;
A = 4'b0011;
B = 4'b0101;
OP = 3'b001;
#10;
// -------------------------------
// AND
// -------------------------------
A = 4'b1100;
B = 4'b1010;
OP = 3'b010;
#10;
// -------------------------------
// OR
// -------------------------------
A = 4'b1100;
B = 4'b1010;
OP = 3'b011;
#10;
// -------------------------------
// XOR
// -------------------------------
A = 4'b1100;
B = 4'b1010;
OP = 3'b100;
#10;
// -------------------------------
// NOT
// -------------------------------
A = 4'b1010;
B = 4'b0000;
OP = 3'b101;
#10;
 // -------------------------------
 // INCREMENT
 // -------------------------------
 A = 4'b0101;
 B = 4'b0000;
 OP = 3'b110;
 #10;
 // -------------------------------
 // DECREMENT
 // -------------------------------
 A = 4'b0101;
 B = 4'b0000;
 OP = 3'b111;
 #10;
 // -------------------------------
 // ZERO RESULT
 // -------------------------------
 A = 4'b0101;
 B = 4'b0101;
 OP = 3'b001;
 #10;
 $finish;
end
 endmodule
Terminal commands
iverilog -o alu_sim alu.v alu_tb.v
vvp alu_sim
gtkwave alu.vcd
EXPERIMENT 9: Design and simulate a sequence detector using Mealy and
Moore Finite State Machine models in Verilog/VHDL. Create testbenches,
verify state transitions using waveform analysis, and perform synthesis.
mealy_1011.v
 module mealy_1011(
      input CLK,
      input RESET,
      input X,
      output reg Z,
      output reg [1:0] STATE
 );
parameter S0 = 2'b00;
parameter S1 = 2'b01;
parameter S2 = 2'b10;
parameter S3 = 2'b11;
reg [1:0] NEXT_STATE;
always @(posedge CLK) begin
  if (RESET)
      STATE <= S0;
  else
      STATE <= NEXT_STATE;
end
always @(*) begin
  NEXT_STATE = S0;
  Z = 1'b0;
  case (STATE)
      S0: begin
         if (X == 1'b0)
            NEXT_STATE = S0;
         else
            NEXT_STATE = S1;
      end
      S1: begin
         if (X == 1'b0)
            NEXT_STATE = S2;
        else
            NEXT_STATE = S1;
      end
      S2: begin
        if (X == 1'b0)
            NEXT_STATE = S0;
        else
            NEXT_STATE = S3;
      end
      S3: begin
        if (X == 1'b0)
            NEXT_STATE = S2;
        else begin
            NEXT_STATE = S1;
            Z = 1'b1;
        end
      end
      default: begin
        NEXT_STATE = S0;
        Z = 1'b0;
      end
  endcase
end
endmodule
moore_1011.v
 module moore_1011(
      input CLK,
      input RESET,
      input X,
      output reg Z,
      output reg [2:0] STATE
 );
 reg [2:0] NEXT_STATE;
 // State definitions
 parameter S0 = 3'b000;
 parameter S1 = 3'b001;
 parameter S2 = 3'b010;
 parameter S3 = 3'b011;
 parameter S4 = 3'b100;
 // State register
 always @(posedge CLK) begin
      if (RESET)
        STATE <= S0;
      else
      STATE <= NEXT_STATE;
end
// Next-state logic
always @(*) begin
  case (STATE)
      // No bits matched
      S0:
        if (X == 1'b1)
            NEXT_STATE = S1;
        else
            NEXT_STATE = S0;
      // Matched 1
      S1:
        if (X == 1'b0)
            NEXT_STATE = S2;
        else
            NEXT_STATE = S1;
      // Matched 10
      S2:
        if (X == 1'b1)
            NEXT_STATE = S3;
        else
            NEXT_STATE = S0;
      // Matched 101
      S3:
         if (X == 1'b1)
            NEXT_STATE = S4;
         else
            NEXT_STATE = S2;
      // Matched 1011
      S4:
         if (X == 1'b0)
            NEXT_STATE = S2;
         else
            NEXT_STATE = S1;
      default:
         NEXT_STATE = S0;
  endcase
end
// Moore output logic
always @(*) begin
  if (STATE == S4)
      Z = 1'b1;
  else
      Z = 1'b0;
end
endmodule
sequence_detector_tb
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
Terminal commands
iverilog -o seq_detector mealy_1011.v moore_1011.v
vvp seq_detector
gtkwave sequence_detector.vcd
EXPERIMENT 10: Design of Traffic Light Controller / PWM Generator using
Verilog HDL PART A — TRAFFIC LIGHT CONTROLLER
traffic_light.v
 module traffic_light(
      input CLK,
      input RESET,
      output reg RED,
      output reg GREEN,
      output reg YELLOW
 );
 reg [1:0] STATE;
 reg [1:0] NEXT_STATE;
 // State definitions
 parameter S_RED = 2'b00;
 parameter S_GREEN = 2'b01;
 parameter S_YELLOW = 2'b10;
 // State register
 always @(posedge CLK) begin
      if (RESET)
        STATE <= S_RED;
      else
        STATE <= NEXT_STATE;
 end
 // Next-state logic
 always @(*) begin
  case (STATE)
      S_RED:
        NEXT_STATE = S_GREEN;
      S_GREEN:
        NEXT_STATE = S_YELLOW;
      S_YELLOW:
        NEXT_STATE = S_RED;
      default:
        NEXT_STATE = S_RED;
  endcase
end
// Output logic
always @(*) begin
  RED = 1'b0;
  GREEN = 1'b0;
  YELLOW = 1'b0;
  case (STATE)
      S_RED:
        RED = 1'b1;
      S_GREEN:
         GREEN = 1'b1;
       S_YELLOW:
         YELLOW = 1'b1;
       default:
         RED = 1'b1;
   endcase
 end
 endmodule
traffic_light_tb.v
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
pwm_generator.v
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
pwm_generator_tb.v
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
Terminal commands
iverilog -o traffic_light traffic_light.v traffic_light_tb.v
vvp traffic_light
gtkwave traffic_light.vcd
iverilog -o pwm pwm_generator.v pwm_generator_tb.v
vvp pwm
gtkwave pwm.vcd
EXPERIMENT 11: Implement FPGA-based interfacing of LEDs and
7-Segment Displays using Verilog/VHDL.
led_interface.v
 module led_interface(
      input CLK,
      input RESET,
      output reg [3:0] LED
 );
 always @(posedge CLK) begin
   if (RESET)
       LED <= 4'b0001;
   else
       LED <= {LED[2:0], LED[3]};
 end
 endmodule
led_interface_tb.v
 module led_interface_tb;
 reg CLK;
 reg RESET;
 wire [3:0] LED;
 led_interface DUT (
      .CLK(CLK),
      .RESET(RESET),
      .LED(LED)
 );
 // Clock generation
 initial begin
      CLK = 0;
      forever
        #5 CLK = ~CLK;
 end
 // Display results
 initial begin
   $monitor("Time = %0t | RESET = %b | LED = %b",
          $time, RESET, LED);
 end
 initial begin
   // Generate VCD
   $dumpfile("led.vcd");
   $dumpvars(0, led_interface_tb);
   // Reset
   RESET = 1;
   #10;
   RESET = 0;
   // Allow several clock cycles
   #100;
   $finish;
 end
 endmodule
seven_segment.v
 module seven_segment(
      input [3:0] HEX,
      output reg [6:0] SEG
 );
 always @(*) begin
      case (HEX)
          4'h0: SEG = 7'b1111110;
          4'h1: SEG = 7'b0110000;
          4'h2: SEG = 7'b1101101;
          4'h3: SEG = 7'b1111001;
          4'h4: SEG = 7'b0110011;
          4'h5: SEG = 7'b1011011;
          4'h6: SEG = 7'b1011111;
          4'h7: SEG = 7'b1110000;
      4'h8: SEG = 7'b1111111;
      4'h9: SEG = 7'b1111011;
      4'hA: SEG = 7'b1110111;
      4'hB: SEG = 7'b0011111;
      4'hC: SEG = 7'b1001110;
      4'hD: SEG = 7'b0111101;
      4'hE: SEG = 7'b1001111;
      4'hF: SEG = 7'b1000111;
      default: SEG = 7'b0000000;
 endcase
end
endmodule
seven_segment_tb
 module seven_segment_tb;
reg [3:0] HEX;
wire [6:0] SEG;
seven_segment DUT (
     .HEX(HEX),
     .SEG(SEG)
);
initial begin
     $dumpfile("seven_segment.vcd");
     $dumpvars(0, seven_segment_tb);
     $monitor("Time = %0t | HEX = %h | SEG = %b",
            $time, HEX, SEG);
     HEX = 4'h0;
     #10;
     HEX = 4'h1;
     #10;
     HEX = 4'h2;
     #10;
     HEX = 4'h3;
     #10;
     HEX = 4'h4;
     #10;
     HEX = 4'h5;
#10;
HEX = 4'h6;
#10;
HEX = 4'h7;
#10;
HEX = 4'h8;
#10;
HEX = 4'h9;
#10;
HEX = 4'hA;
#10;
HEX = 4'hB;
#10;
HEX = 4'hC;
#10;
HEX = 4'hD;
#10;
HEX = 4'hE;
#10;
HEX = 4'hF;
#10;
   $finish;
 end
 endmodule
Terminal commands
iverilog -o led_sim led_interface.v led_interface_tb.v
vvp led_sim
gtkwave led.vcd
iverilog -o seven_segment_sim seven_segment.v seven_segment_tb.v
vvp seven_segment_sim
gtkwave seven_segment.vcd
EXPERIMENT 12: DESIGN AND IMPLEMENTATION OF A DIGITAL CLOCK
USING VERILOG HDL WITH 7-SEGMENT DISPLAY INTERFACING
digital_clock.v
 module digital_clock(
     input CLK,
     input RESET,
     output reg [3:0] H1,
     output reg [3:0] H0,
     output reg [3:0] M1,
     output reg [3:0] M0,
     output reg [3:0] S1,
     output reg [3:0] S0
);
always @(posedge CLK) begin
     if (RESET) begin
       H1 <= 4'd0;
       H0 <= 4'd0;
       M1 <= 4'd0;
       M0 <= 4'd0;
       S1 <= 4'd0;
       S0 <= 4'd0;
     end
     else begin
       // Seconds units
if (S0 == 4'd9) begin
  S0 <= 4'd0;
  // Seconds tens
  if (S1 == 4'd5) begin
     S1 <= 4'd0;
     // Minutes units
     if (M0 == 4'd9) begin
       M0 <= 4'd0;
       // Minutes tens
       if (M1 == 4'd5) begin
          M1 <= 4'd0;
          // Hours
          if ((H1 == 4'd2) && (H0 == 4'd3)) begin
            H1 <= 4'd0;
            H0 <= 4'd0;
          end
          else if (H0 == 4'd9) begin
            H0 <= 4'd0;
            H1 <= H1 + 1'b1;
        end
        else begin
            H0 <= H0 + 1'b1;
        end
      end
      else begin
        M1 <= M1 + 1'b1;
      end
  end
  else begin
      M0 <= M0 + 1'b1;
  end
end
else begin
  S1 <= S1 + 1'b1;
        end
            end
        else begin
            S0 <= S0 + 1'b1;
        end
      end
 end
 endmodule
seven_segment.v
 module seven_segment(
      input [3:0] BCD,
      output reg [6:0] SEG
 );
 always @(*) begin
      case (BCD)
        4'd0: SEG = 7'b1111110;
        4'd1: SEG = 7'b0110000;
        4'd2: SEG = 7'b1101101;
       4'd3: SEG = 7'b1111001;
       4'd4: SEG = 7'b0110011;
       4'd5: SEG = 7'b1011011;
       4'd6: SEG = 7'b1011111;
       4'd7: SEG = 7'b1110000;
       4'd8: SEG = 7'b1111111;
       4'd9: SEG = 7'b1111011;
       default:
         SEG = 7'b0000000;
   endcase
 end
 endmodule
digital_clock_tb
 module digital_clock_tb;
 reg CLK;
 reg RESET;
 wire [3:0] H1;
 wire [3:0] H0;
 wire [3:0] M1;
 wire [3:0] M0;
 wire [3:0] S1;
 wire [3:0] S0;
 digital_clock DUT (
      .CLK(CLK),
      .RESET(RESET),
      .H1(H1),
      .H0(H0),
      .M1(M1),
      .M0(M0),
      .S1(S1),
      .S0(S0)
 );
 // Clock generation
 initial begin
      CLK = 0;
      forever
         #5 CLK = ~CLK;
 end
 // Display values
 initial begin
   $monitor(
      "Time=%0t | %d%d:%d%d:%d%d",
      $time,
      H1, H0,
      M1, M0,
      S1, S0
   );
 end
 initial begin
   $dumpfile("digital_clock.vcd");
   $dumpvars(0, digital_clock_tb);
   RESET = 1;
   #10;
   RESET = 0;
   // Run simulation
   #1000;
   $finish;
 end
 endmodule
Terminal commands
iverilog -o digital_clock digital_clock.v digital_clock_tb.v
vvp digital_clock
gtkwave digital_clock.vcd
