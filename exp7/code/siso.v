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
