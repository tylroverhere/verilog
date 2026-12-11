module traffic_light(
     input CLK,
     input RESET,
     output reg RED,
     output reg GREEN,
     output reg YELLOW
);
reg [1:0] STATE;
reg [1:0] NEXT_STATE;
// State definitions
parameter S_RED = 2'b00;
parameter S_GREEN = 2'b01;
parameter S_YELLOW = 2'b10;
// State register
always @(posedge CLK) begin
     if (RESET)
       STATE <= S_RED;
     else
       STATE <= NEXT_STATE;
end
// Next-state logic
always @(*) begin
 case (STATE)
     S_RED:
       NEXT_STATE = S_GREEN;
     S_GREEN:
       NEXT_STATE = S_YELLOW;
     S_YELLOW:
       NEXT_STATE = S_RED;
     default:
       NEXT_STATE = S_RED;
 endcase
end
// Output logic
always @(*) begin
 RED = 1'b0;
 GREEN = 1'b0;
 YELLOW = 1'b0;
 case (STATE)
     S_RED:
       RED = 1'b1;
     S_GREEN:
        GREEN = 1'b1;
      S_YELLOW:
        YELLOW = 1'b1;
      default:
        RED = 1'b1;
   endcase
 end
 endmodule
