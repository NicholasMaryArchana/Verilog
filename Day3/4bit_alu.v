module bit_alu(
input [3:0]a,b,c,
output reg [7:0]cout
);
always @(a or b or c)
begin
	case (c)
	4'b0000:cout=(a+b);
	4'b0001:cout=(a-b);
	4'b0010:cout=(a*b);
	4'b0011:cout=(a/b);
	4'b0100:cout=(a&b);
	4'b0101:cout=(a|b);
	4'b0110:cout=~(a&b);
	4'b0111:cout=~(a | b);
	4'b1000:cout=(a^b);
	4'b1001:cout=(a ~^ b);
	4'b1010:cout=(~a);
	default: cout = 8'b0;
	endcase
end
endmodule

