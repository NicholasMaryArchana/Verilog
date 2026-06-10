module mult(
	input [1:0]a,
	input [1:0]b,
	output [3:0]c
);
wire c1_int,c2_int,c3_int,c4_int;
wire cout1;
assign c[0]=a[0]&&b[0];
assign c1_int=a[0]&&b[1];
assign c2_int=a[1]&&b[0];
assign c3_int=a[1]&&b[1];
half_adder hadder0(.a(c1_int),.b(c2_int),.s(c[1]),.c(c4_int));
half_adder hadder1(.a(c4_int),.b(c3_int),.s(c[2]),.c(cout1));
assign c[3]=cout1;
endmodule
