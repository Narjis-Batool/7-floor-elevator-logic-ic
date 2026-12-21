module Encoder(Q0, Q1, Q2, Valid, I0, I1, I2, I3, I4, I5, I6, I7);
output Q0, Q1, Q2, Valid;
input I0, I1, I2, I3, I4, I5, I6, I7;
assign Valid = I0 | I1 | I2 | I3 | I4 | I5 | I6 | I7;
assign {Q2, Q1, Q0} = I7 ? 3'd7 : I6 ? 3'd6 : I5 ? 3'd5 : I4 ? 3'd4 : I3 ? 3'd3 : I2 ? 3'd2 : I1 ? 3'd1 : 3'd0;
endmodule
