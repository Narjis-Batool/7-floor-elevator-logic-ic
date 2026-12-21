module TB_FloorCounter();
wire F0, F1, F2;
reg CLK, UP, DOWN;
FloorCounter uut(F0, F1, F2, CLK, UP, DOWN);
initial begin
CLK = 0;
forever #50 CLK = ~CLK;
end
initial begin
UP = 0; DOWN = 0;
#10 UP = 1;
#300 UP = 0;
#210 DOWN = 1;
#200 DOWN = 0;
#10 DOWN = 1;
#200 DOWN = 0;
#10 $stop;
end
endmodule