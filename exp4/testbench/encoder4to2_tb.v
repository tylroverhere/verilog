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
