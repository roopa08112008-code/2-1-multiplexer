//====================================================
// Testbench for 2:1 Multiplexer
//====================================================

module mux_2to1_tb;

reg I0;
reg I1;
reg S;
wire Y;

// Instantiate the design
mux_2to1 uut (
    .I0(I0),
    .I1(I1),
    .S(S),
    .Y(Y)
);

initial begin

    $display("==================================");
    $display("       2:1 MULTIPLEXER TEST");
    $display("==================================");
    $display("I0  I1  S  |  Y");
    $display("----------------");

    // Test Case 1
    I0 = 0; I1 = 0; S = 0;
    #10;
    $display("%b   %b   %b  |  %b", I0, I1, S, Y);

    // Test Case 2
    I0 = 0; I1 = 1; S = 0;
    #10;
    $display("%b   %b   %b  |  %b", I0, I1, S, Y);

    // Test Case 3
    I0 = 1; I1 = 0; S = 0;
    #10;
    $display("%b   %b   %b  |  %b", I0, I1, S, Y);

    // Test Case 4
    I0 = 1; I1 = 1; S = 0;
    #10;
    $display("%b   %b   %b  |  %b", I0, I1, S, Y);

    // Test Case 5
    I0 = 0; I1 = 0; S = 1;
    #10;
    $display("%b   %b   %b  |  %b", I0, I1, S, Y);

    // Test Case 6
    I0 = 0; I1 = 1; S = 1;
    #10;
    $display("%b   %b   %b  |  %b", I0, I1, S, Y);

    // Test Case 7
    I0 = 1; I1 = 0; S = 1;
    #10;
    $display("%b   %b   %b  |  %b", I0, I1, S, Y);

    // Test Case 8
    I0 = 1; I1 = 1; S = 1;
    #10;
    $display("%b   %b   %b  |  %b", I0, I1, S, Y);

    $display("----------------");
    $display("Simulation completed successfully.");

    $finish;
end

endmodule