module up_down_counter (
     input CLK,
     input UP,
     input DOWN,
     output reg [3:0] Q
);
     reg [3:0] T;
// T-input combinational logic
always @(*) begin
  // LSB always toggles
  T[0] = UP | DOWN;
  // Toggle conditions for higher-order bits
  T[1] = (UP & Q[0]) |
       (DOWN & ~Q[0]);
  T[2] = (UP & Q[1] & Q[0]) |
       (DOWN & ~Q[1] & ~Q[0]);
  T[3] = (UP & Q[2] & Q[1] & Q[0]) |
       (DOWN & ~Q[2] & ~Q[1] & ~Q[0]);
end
// T flip-flops
always @(posedge CLK) begin
  Q[0] <= Q[0] ^ T[0];
  Q[1] <= Q[1] ^ T[1];
  Q[2] <= Q[2] ^ T[2];
  Q[3] <= Q[3] ^ T[3];
end
endmodule
