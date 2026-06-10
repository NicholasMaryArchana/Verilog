module up_down_counter(input clk,rst,up_down,output [7:0] counter);
reg [7:0] counter_up_down;
always @(posedge clk or posedge rst)
begin
if (rst)
	counter_up_down<=8'h0;
else if(~up_down)
	counter_up_down<=counter_up_down + 8'd1;
else
	counter_up_down<=counter_up_down - 8'd1;
end
assign counter = counter_up_down;
endmodule

