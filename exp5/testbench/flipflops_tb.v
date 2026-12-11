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
