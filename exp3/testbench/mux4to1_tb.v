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
