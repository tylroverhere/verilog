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
