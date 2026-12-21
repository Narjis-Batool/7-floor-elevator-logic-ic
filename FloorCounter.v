module FloorCounter(F0, F1, F2, CLK, UP, DOWN);
output reg F0, F1, F2;
input CLK, UP, DOWN;
initial begin
F0 = 0;
F1 = 0;
F2 = 0;
end
always @(posedge CLK) begin
if (UP) {F2, F1, F0} <= {F2, F1, F0} + 1;
else if (DOWN) {F2, F1, F0} <= {F2, F1, F0} - 1;
end
endmodule
