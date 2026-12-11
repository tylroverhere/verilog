module mealy_1011(
     input CLK,
     input RESET,
     input X,
     output reg Z,
     output reg [1:0] STATE
);
parameter S0 = 2'b00;
parameter S1 = 2'b01;
parameter S2 = 2'b10;
parameter S3 = 2'b11;
reg [1:0] NEXT_STATE;
always @(posedge CLK) begin
 if (RESET)
     STATE <= S0;
 else
     STATE <= NEXT_STATE;
end
always @(*) begin
 NEXT_STATE = S0;
 Z = 1'b0;
 case (STATE)
     S0: begin
        if (X == 1'b0)
           NEXT_STATE = S0;
        else
           NEXT_STATE = S1;
     end
     S1: begin
        if (X == 1'b0)
           NEXT_STATE = S2;
       else
           NEXT_STATE = S1;
     end
     S2: begin
       if (X == 1'b0)
           NEXT_STATE = S0;
       else
           NEXT_STATE = S3;
     end
     S3: begin
       if (X == 1'b0)
           NEXT_STATE = S2;
       else begin
           NEXT_STATE = S1;
           Z = 1'b1;
       end
     end
     default: begin
       NEXT_STATE = S0;
       Z = 1'b0;
     end
 endcase
end
endmodule
