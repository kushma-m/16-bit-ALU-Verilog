
module ARITHMETIC_UNIT

#(
    parameter IN_DATA_WIDTH  = 16,
              OUT_DATA_WIDTH = 32
)

(
    input wire signed [IN_DATA_WIDTH-1:0] A,
    input wire signed [IN_DATA_WIDTH-1:0] B,
    input wire [1:0] ALU_FUNC,
    input wire CLK,
    input wire RST,
    input wire Arith_enable,

    output reg signed [OUT_DATA_WIDTH-1:0] Arith_OUT,
    output reg Arith_Flag
);

// Internal signals
reg signed [OUT_DATA_WIDTH-1:0] Arith_OUT_comb;
reg Arith_Flag_comb;

// Sequential logic
always @(posedge CLK or negedge RST)
begin
    if (!RST)
    begin
        Arith_OUT  <= 'b0;
        Arith_Flag <= 1'b0;
    end
    else
    begin
        Arith_OUT  <= Arith_OUT_comb;
        Arith_Flag <= Arith_Flag_comb;
    end
end

// Combinational logic
always @(*)
begin
    Arith_OUT_comb  = 'b0;
    Arith_Flag_comb = 1'b0;

    if (Arith_enable)
    begin
        Arith_Flag_comb = 1'b1;

        case (ALU_FUNC)

            // Addition
            2'b00:
                Arith_OUT_comb = A + B;

            // Subtraction
            2'b01:
                Arith_OUT_comb = A - B;

            // Multiplication
            2'b10:
                Arith_OUT_comb = A * B;

            // Division
            2'b11:
            begin
                if (B != 0)
                    Arith_OUT_comb = A / B;
                else
                    Arith_OUT_comb = 'b0;
            end

            default:
            begin
                Arith_OUT_comb  = 'b0;
                Arith_Flag_comb = 1'b0;
            end

        endcase
    end
end

endmodule
