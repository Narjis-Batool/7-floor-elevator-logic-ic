module CallReqFF(CallMode, ReqMode, CLK);
output reg CallMode, ReqMode;
input CLK;
initial begin
CallMode = 1;
ReqMode = 0;
end
always @(negedge CLK) begin
CallMode <= ReqMode;
ReqMode <= ~ReqMode;
end
endmodule
