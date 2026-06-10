`timescale 1ns/1ns
module up_down_counter_tb;

reg clk;
reg rst;
reg up_down;
wire [7:0] counter;

// Instantiate the DUT (Device Under Test)
up_down_counter uut (
    .clk(clk),
    .rst(rst),
    .up_down(up_down),
    .counter(counter)
);
always #5 clk = ~clk;

initial
begin
    // Initialize signals
    clk = 0;
    rst = 1;
    up_down = 0;

    // Apply reset
    #10;
    rst = 0;
    #90 rst=1;

    // Count UP
    up_down = 0;
    #100;

    // Count DOWN
    up_down = 1;
    #100;

    // Count UP again
    up_down = 0;
    #50;

    // Apply reset during operation
    rst = 1;
    #10;
    rst = 0;

    // Count DOWN
    up_down = 1;
    #50;
    up_down = 0;
    #50;


    $finish;
end


endmodule
