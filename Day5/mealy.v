module mealy(
    input clk,
    input rst,
    input din,
    output reg dout
);

parameter s0=0,
          s1=1,
          s2=2,
          s3=3,
          s4=4;

reg [2:0] state;

always @(posedge clk or posedge rst)
begin
    if(rst)
    begin
        state <= s0;
        dout  <= 0;
    end
    else
    begin
        case(state)

        s0:
        begin
            dout <= 0;
            if(din)
                state <= s1;
            else
                state <= s0;
        end

        s1:
        begin
            dout <= 0;
            if(din)
                state <= s2;
            else
                state <= s0;
        end

        s2:
        begin
            dout <= 0;
            if(din)
                state <= s2;
            else
                state <= s3;
        end

        s3:
        begin
            if(din)
            begin
                state <= s4;
                dout <= 1;   
            end
            else
            begin
                state <= s0;
                dout <= 0;
            end
        end

        s4:
        begin
            dout <= 0;
            if(din)
                state <= s2;
            else
                state <= s0;
        end

        default:
        begin
            state <= s0;
            dout <= 0;
        end

        endcase
    end
end

endmodule
