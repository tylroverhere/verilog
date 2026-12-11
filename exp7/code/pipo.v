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
