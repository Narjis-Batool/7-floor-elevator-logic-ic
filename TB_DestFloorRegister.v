module TB_DestFloorRegister();
wire Q0, Q1, Q2;
reg C0, C1, C2, C3, C4, C5, C6, C7, R0, R1, R2, R3, R4, R5, R6, R7;
reg ModeClk;
DestFloorRegister uut(Q0, Q1, Q2, C0, C1, C2, C3, C4, C5, C6, C7, R0, R1, R2, R3, R4, R5, R6, R7, ModeClk);

initial begin
ModeClk = 0;
forever #10 ModeClk = ~ModeClk;
end

initial begin
{ C7, C6, C5, C4, C3, C2, C1, C0 } = 8'b0;
{ R7, R6, R5, R4, R3, R2, R1, R0 } = 8'b0;
#105 C5 = 1;
#100 C5 = 0;
#100 R3 = 1;
#100 R3 = 0;
#100 C6 = 1; R1 = 1;
#100 C6 = 0; R1 = 0;
#100 $stop;
end
endmodule
