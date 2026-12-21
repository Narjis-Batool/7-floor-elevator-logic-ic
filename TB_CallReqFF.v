module TB_CallReqFF();
wire CallMode, ReqMode;
reg CLK;
CallReqFF uut(CallMode, ReqMode, CLK);
initial begin
CLK = 0;
forever #50 CLK = ~CLK;
end
initial begin
#260 $stop;
end
endmodule
