//====================================================
// 2:1 Multiplexer
//====================================================
// Inputs  : I0, I1
// Select  : S
// Output  : Y
//
// When S = 0, Y = I0
// When S = 1, Y = I1
//====================================================

module mux_2to1 (
    input  I0,
    input  I1,
    input  S,
    output Y
);

assign Y = (~S & I0) | (S & I1);

endmodule