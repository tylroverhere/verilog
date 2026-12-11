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
