module TB_Elevator();
wire UP, STOP, DOWN, Q0, Q1, Q2, F0, F1, F2;
reg C0, C1, C2, C3, C4, C5, C6, C7, R0, R1, R2, R3, R4, R5, R6, R7;
reg ModeClk, FloorClk;
Elevator uut(UP, STOP, DOWN, Q0, Q1, Q2, F0, F1, F2, C0, C1, C2, C3, C4, C5, C6, C7, R0, R1, R2, R3, R4, R5, R6, R7, ModeClk, FloorClk);

initial begin
ModeClk = 0;
forever #10 ModeClk = ~ModeClk;
end

initial begin
FloorClk = 0;
forever #50 FloorClk = ~FloorClk;
end

initial begin
{ C7, C6, C5, C4, C3, C2, C1, C0 } = 8'b0;
{ R7, R6, R5, R4, R3, R2, R1, R0 } = 8'b0;
#105 C5 = 1;
#100 C5 = 0;
#500 R2 = 1;
#100 R2 = 0;
#400 C7 = 1;
#100 C7 = 0;
#600 $stop;
end
endmodule
