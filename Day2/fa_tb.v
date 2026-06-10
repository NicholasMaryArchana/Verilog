module fa_test;

reg a,b,c;
wire sum,carry;

fa_case dut(a,b,c,sum,carry);

initial
begin
    a=0; b=0; c=0;
    #10 a=0; b=0; c=1;
    #10 a=0; b=1; c=0;
    #10 a=0; b=1; c=1;
    #10 a=1; b=0; c=0;
    #10 a=1; b=0; c=1;
    #10 a=1; b=1; c=0;
    #10 a=1; b=1; c=1;
    #10 a=0; b=1; c=1;
    #10 $finish;
end

initial
    $monitor("Time=%0t a=%b b=%b c=%b sum=%b carry=%b",
             $time,a,b,c,sum,carry);

endmodule
