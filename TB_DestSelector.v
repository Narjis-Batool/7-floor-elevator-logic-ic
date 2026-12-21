module TB_DestSelector();
wire FlrIn0, FlrIn1, FlrIn2, Load;
reg CallMode, ReqMode, CallCode0, CallCode1, CallCode2, ReqCode0, ReqCode1, ReqCode2, CallValid, ReqValid;
DestSelector uut(FlrIn0, FlrIn1, FlrIn2, Load, CallMode, ReqMode, CallCode0, CallCode1, CallCode2, ReqCode0, ReqCode1, ReqCode2, CallValid, ReqValid);
initial begin
{ CallCode2, CallCode1, CallCode0 } = 3'd5;
{ ReqCode2, ReqCode1, ReqCode0 } = 3'd2;
CallValid = 1; ReqValid = 1;
CallMode = 1; ReqMode = 0;
#10 CallMode = 0; ReqMode = 1;
#10 ReqValid = 0;
#10 CallMode = 1; ReqMode = 0;
#10 CallValid = 0;
#10 $stop;
end
endmodule
