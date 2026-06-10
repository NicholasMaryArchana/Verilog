module lfsr_tb;
reg clk, rst;
wire [3:0] out;
lfsr uut(
.out(out),
.clk(clk),
.rst(rst)
);
initial
begin
clk = 0;
forever #5 clk = ~clk;
end
initial
begin
rst = 1;
#10 rst = 0;
#90 rst = 1;

#100 $finish;
end

endmodule
