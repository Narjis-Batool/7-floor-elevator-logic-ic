
module Comparator(STOP, UP, DOWN, Q0, Q1, Q2, F0, F1, F2);
output STOP, UP, DOWN;
input Q0, Q1, Q2, F0, F1, F2;
assign STOP = ({Q2, Q1, Q0} == {F2, F1, F0});
assign UP = ({Q2, Q1, Q0} > {F2, F1, F0});
assign DOWN = ({Q2, Q1, Q0} < {F2, F1, F0});
endmodule