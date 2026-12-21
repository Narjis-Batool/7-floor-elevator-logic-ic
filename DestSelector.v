module DestSelector(FlrIn0, FlrIn1, FlrIn2, Load, CallMode, ReqMode, CallCode0, CallCode1, CallCode2, ReqCode0, ReqCode1, ReqCode2, CallValid, ReqValid);
output FlrIn0, FlrIn1, FlrIn2, Load;
input CallMode, ReqMode, CallCode0, CallCode1, CallCode2, ReqCode0, ReqCode1, ReqCode2, CallValid, ReqValid;
assign FlrIn0 = (CallMode & CallCode0) | (ReqMode & ReqCode0);
assign FlrIn1 = (CallMode & CallCode1) | (ReqMode & ReqCode1);
assign FlrIn2 = (CallMode & CallCode2) | (ReqMode & ReqCode2);
assign #1 Load = (CallMode & CallValid) | (ReqMode & ReqValid);
endmodule
