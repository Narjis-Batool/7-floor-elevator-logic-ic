module CodeRegister(Q0, Q1, Q2, D0, D1, D2, Load);
output reg Q0, Q1, Q2;
input D0, D1, D2, Load;
initial begin
Q0 = 0;
Q1 = 0;
Q2 = 0;
end
always @(posedge Load) begin
Q0 <= D0;
Q1 <= D1;
Q2 <= D2;
end
endmodule
