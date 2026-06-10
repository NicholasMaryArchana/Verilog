`timescale 1ns/1ns
module bit_alu_tb;

reg  [3:0] a, b;
reg  [3:0] c;
wire [7:0] cout;

bit_alu uut(
    .a(a),
    .b(b),
    .c(c),
    .cout(cout)
);

initial
begin
    a = 4'b1010;   // 10
    b = 4'b0011;   // 3

    c = 4'b0000; #10;  // ADD
    c = 4'b0001; #10;  // SUB
    c = 4'b0010; #10;  // MUL
    c = 4'b0011; #10;  // DIV
    c = 4'b0100; #10;  // AND
    c = 4'b0101; #10;  // OR
    c = 4'b0110; #10;  // NAND
    c = 4'b0111; #10;  // NOR
    c = 4'b1000; #10;  // XOR
    c = 4'b1001; #10;  // XNOR
    c = 4'b1010; #10;  // NOT A

    #10 $finish;
end
endmodule
