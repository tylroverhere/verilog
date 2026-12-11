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
