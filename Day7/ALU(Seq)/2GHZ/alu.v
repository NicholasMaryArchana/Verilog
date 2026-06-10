module bit_alu (
    input clk,
    input rst,
    input [3:0] a,
    input [3:0] b,
    input [3:0] c,
    output reg [7:0] cout
);

always @(posedge clk or posedge rst)
begin
    if (rst)
        cout <= 8'b00000000;
    else
    begin
        case (c)
            4'b0000: cout <= (a + b);      // Addition
            4'b0001: cout <= (a - b);      // Subtraction
            4'b0010: cout <= (a * b);      // Multiplication
            4'b0011: cout <= (a / b);      // Division
            4'b0100: cout <= (a & b);      // AND
            4'b0101: cout <= (a | b);      // OR
            4'b0110: cout <= ~(a & b);     // NAND
            4'b0111: cout <= ~(a | b);     // NOR
            4'b1000: cout <= (a ^ b);      // XOR
            4'b1001: cout <= (a ~^ b);     // XNOR
            4'b1010: cout <= (~a);         // NOT
            default: cout <= 8'b00000000;
        endcase
    end
end

endmodule
