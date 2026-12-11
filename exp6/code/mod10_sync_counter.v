module mod10_sync_counter (
     input CLK,
     input RESET,
     output reg [3:0] Q
);
     reg [3:0] T;
     // T-input logic
     always @(*) begin
       // LSB
       T[0] = 1'b1;
       // Second bit
       T[1] = Q[0];
       // Third bit
       T[2] = Q[1] & Q[0];
       // Fourth bit
   T[3] = Q[2] & Q[1] & Q[0];
 end
 // Synchronous T flip-flops
 always @(posedge CLK) begin
   if (RESET)
       Q <= 4'b0000;
   // After 9 (1001), return to 0
   else if (Q == 4'b1001)
       Q <= 4'b0000;
   else begin
       Q[0] <= Q[0] ^ T[0];
       Q[1] <= Q[1] ^ T[1];
       Q[2] <= Q[2] ^ T[2];
       Q[3] <= Q[3] ^ T[3];
   end
 end
endmodule
