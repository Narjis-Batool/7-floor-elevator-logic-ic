module TB_Comparator();
wire STOP, UP, DOWN;
reg Q0, Q1, Q2, F0, F1, F2;
integer i;
Comparator uut(STOP, UP, DOWN, Q0, Q1, Q2, F0, F1, F2);
initial begin
for (i = 0; i < 64; i = i + 1) begin
{ Q2, Q1, Q0, F2, F1, F0 } = i;
#10;
end
$stop;
end
endmodule
