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
