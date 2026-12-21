module Elevator(UP, STOP, DOWN, Q0, Q1, Q2, F0, F1, F2, C0, C1, C2, C3, C4, C5, C6, C7, R0, R1, R2, R3, R4, R5, R6, R7, ModeClk, FloorClk);
output UP, STOP, DOWN, Q0, Q1, Q2, F0, F1, F2;
input C0, C1, C2, C3, C4, C5, C6, C7, R0, R1, R2, R3, R4, R5, R6, R7, ModeClk, FloorClk;

DestFloorRegister DestReg(Q0, Q1, Q2, C0, C1, C2, C3, C4, C5, C6, C7, R0, R1, R2, R3, R4, R5, R6, R7, ModeClk);
Comparator FloorCompare(STOP, UP, DOWN, Q0, Q1, Q2, F0, F1, F2);
FloorCounter FloorCount(F0, F1, F2, FloorClk, UP, DOWN);
endmodule
