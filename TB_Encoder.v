module TB_Encoder();
wire Q0, Q1, Q2, Valid;
reg I0, I1, I2, I3, I4, I5, I6, I7;
integer i;
Encoder uut(Q0, Q1, Q2, Valid, I0, I1, I2, I3, I4, I5, I6, I7);
initial begin
{ I7, I6, I5, I4, I3, I2, I1, I0 } = 8'b0;
#10;
for (i = 0; i < 8; i = i + 1) begin
{ I7, I6, I5, I4, I3, I2, I1, I0 } = 8'b1 << i;
#10;
end
{ I7, I6, I5, I4, I3, I2, I1, I0 } = 8'b00101010;
#10 $stop;
end
endmodule
