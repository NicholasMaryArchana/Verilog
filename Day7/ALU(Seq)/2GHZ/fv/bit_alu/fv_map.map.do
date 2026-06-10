
//input ports
add mapped point clk clk -type PI PI
add mapped point rst rst -type PI PI
add mapped point a[3] a[3] -type PI PI
add mapped point a[2] a[2] -type PI PI
add mapped point a[1] a[1] -type PI PI
add mapped point a[0] a[0] -type PI PI
add mapped point b[3] b[3] -type PI PI
add mapped point b[2] b[2] -type PI PI
add mapped point b[1] b[1] -type PI PI
add mapped point b[0] b[0] -type PI PI
add mapped point c[3] c[3] -type PI PI
add mapped point c[2] c[2] -type PI PI
add mapped point c[1] c[1] -type PI PI
add mapped point c[0] c[0] -type PI PI

//output ports
add mapped point cout[7] cout[7] -type PO PO
add mapped point cout[6] cout[6] -type PO PO
add mapped point cout[5] cout[5] -type PO PO
add mapped point cout[4] cout[4] -type PO PO
add mapped point cout[3] cout[3] -type PO PO
add mapped point cout[2] cout[2] -type PO PO
add mapped point cout[1] cout[1] -type PO PO
add mapped point cout[0] cout[0] -type PO PO

//inout ports




//Sequential Pins
add mapped point cout[5]/q cout_reg[5]/Q -type DFF DFF
add mapped point cout[4]/q cout_reg[4]/Q -type DFF DFF
add mapped point cout[6]/q cout_reg[6]/Q -type DFF DFF
add mapped point cout[7]/q cout_reg[7]/Q -type DFF DFF
add mapped point cout[3]/q cout_reg[3]/Q -type DFF DFF
add mapped point cout[1]/q cout_reg[1]/Q -type DFF DFF
add mapped point cout[0]/q cout_reg[0]/Q -type DFF DFF
add mapped point cout[2]/q cout_reg[2]/Q -type DFF DFF



//Black Boxes



//Empty Modules as Blackboxes
