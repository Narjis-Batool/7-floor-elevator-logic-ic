module DestFloorRegister(Q0, Q1, Q2, C0, C1, C2, C3, C4, C5, C6, C7, R0, R1, R2, R3, R4, R5, R6, R7, ModeClk);
output Q0, Q1, Q2;
input C0, C1, C2, C3, C4, C5, C6, C7, R0, R1, R2, R3, R4, R5, R6, R7, ModeClk;
wire QC0, QC1, QC2, QR0, QR1, QR2, CallValid, ReqValid, CallMode, ReqMode, FlrIn0, FlrIn1, FlrIn2, Load;

Encoder CallEncoder(QC0, QC1, QC2, CallValid, C0, C1, C2, C3, C4, C5, C6, C7);
Encoder ReqEncoder(QR0, QR1, QR2, ReqValid, R0, R1, R2, R3, R4, R5, R6, R7);
CallReqFF ModeFF(CallMode, ReqMode, ModeClk);
DestSelector Selector(FlrIn0, FlrIn1, FlrIn2, Load, CallMode, ReqMode, QC0, QC1, QC2, QR0, QR1, QR2, CallValid, ReqValid);
CodeRegister Register(Q0, Q1, Q2, FlrIn0, FlrIn1, FlrIn2, Load);
endmodule
