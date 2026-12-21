module TB_CodeRegister();
wire Q0, Q1, Q2;
reg D0, D1, D2, Load;
CodeRegister uut(Q0, Q1, Q2, D0, D1, D2, Load);
initial begin
Load = 0;
{ D2, D1, D0 } = 3'd5;
#10 Load = 1;
#10 { D2, D1, D0 } = 3'd2;
#10 Load = 0;
#10 Load = 1;
#10 $stop;
end
endmodule
