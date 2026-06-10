module mux4x1_tb;

reg i0, i1, i2, i3;
reg [1:0] sel;
wire y;

mux4x1 dut(i0, i1, i2, i3, sel, y);

initial
begin
    i0 = 0; i1 = 1; i2 = 0; i3 = 1;

    sel = 2'b00; #10;
    sel = 2'b01; #10;
    sel = 2'b10; #10;
    sel = 2'b11; #10;

    $finish;
end

initial
begin
    $monitor("Time=%0t sel=%b y=%b", $time, sel, y);
end

endmodule
