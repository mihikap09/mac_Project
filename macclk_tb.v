`timescale 1ns/1ps

module macclk_tb;

reg clk, rst;
reg [7:0] A, B;
reg [15:0] C;
wire [15:0] Y;

mac uut (
    .clk(clk),
    .rst(rst),
    .A(A),
    .B(B),
    .C(C),
    .Y(Y)
);

// Clock generation
always #5 clk = ~clk;

initial begin
    clk = 0;
    rst = 1;

    #10 rst = 0;

    // Test 1
    A = 3; B = 4; C = 2;
    #10;

    // Test 2
    A = 5; B = 6; C = 1;
    #10;

    // Test 3
    A = 10; B = 10; C = 5;
    #10;

    #100 $finish;
end

initial begin
    $monitor("Time=%0t | A=%d B=%d C=%d | Y=%d", $time, A, B, C, Y);
    $dumpfile("macclk.vcd");
    $dumpvars(0, macclk_tb);
end

endmodule
