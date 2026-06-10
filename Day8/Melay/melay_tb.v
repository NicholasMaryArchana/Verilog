`timescale 1ns/1ns
module mealy_tb ;
reg clk,rst,din;
wire dout;
integer i;

mealy uut(clk,rst,din,dout);
initial  
  forever #5 clk=~clk;
initial begin
 rst=1'b1; clk=1'b0; din=0;
#5; rst=1'b0;
   for(i=0;i<100;i=i+1) begin
    @(posedge clk);
    din=$random;
    end
    #50; $finish;
end
endmodule

