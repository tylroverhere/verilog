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
