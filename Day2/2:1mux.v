module mux2x1(
    input i0,
    input i1,
    input sel,
    output reg y
);

always @(i0 or i1 or sel)
begin
    case(sel)
        1'b0: y = i0;
        1'b1: y = i1;
    endcase
end

endmodule
