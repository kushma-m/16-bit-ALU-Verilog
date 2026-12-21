module ALU_16B (

    input wire [15:0] A, B,
    input wire [3:0] ALU_FUN,
    input wire CLK,

    output reg Arith_Flag,
    output reg Carry_Flag,
    output reg Logic_Flag,
    output reg CMP_Flag,
    output reg Shift_Flag,
    output reg DivZero_Flag,

    output reg [31:0] ALU_OUT

);

// Internal signal
reg [31:0] ALU_OUT_Comb;

// Sequential logic
always @(posedge CLK)
begin
    ALU_OUT <= ALU_OUT_Comb;
end

// Combinational logic
always @(*)
begin

    // Default values
    Arith_Flag = 1'b0;
    Carry_Flag = 1'b0;
    Logic_Flag = 1'b0;
    CMP_Flag = 1'b0;
    Shift_Flag = 1'b0;
    DivZero_Flag = 1'b0;

    ALU_OUT_Comb = 32'b0;

    case (ALU_FUN)

    // Addition
    4'b0000:
    begin
        {Carry_Flag, ALU_OUT_Comb[15:0]} =
            {1'b0, A} + {1'b0, B};

        ALU_OUT_Comb[31:16] = 16'b0;
        Arith_Flag = 1'b1;
    end

    // Subtraction
    4'b0001:
    begin
        ALU_OUT_Comb = {16'b0, (A - B)};
        Carry_Flag = (A < B);
        Arith_Flag = 1'b1;
    end

    // Multiplication - Full 32-bit result
    4'b0010:
    begin
        ALU_OUT_Comb = {16'b0, A} * {16'b0, B};
        Arith_Flag = 1'b1;
    end

    // Division with divide-by-zero protection
    4'b0011:
    begin
        Arith_Flag = 1'b1;

        if (B == 16'b0)
        begin
            ALU_OUT_Comb = 32'b0;
            DivZero_Flag = 1'b1;
        end
        else
        begin
            ALU_OUT_Comb = A / B;
        end
    end

    // AND
    4'b0100:
    begin
        ALU_OUT_Comb = A & B;
        Logic_Flag = 1'b1;
    end

    // OR
    4'b0101:
    begin
        ALU_OUT_Comb = A | B;
        Logic_Flag = 1'b1;
    end

    // NAND
    4'b0110:
    begin
        ALU_OUT_Comb = ~(A & B);
        Logic_Flag = 1'b1;
    end

    // NOR
    4'b0111:
    begin
        ALU_OUT_Comb = ~(A | B);
        Logic_Flag = 1'b1;
    end

    // XOR
    4'b1000:
    begin
        ALU_OUT_Comb = A ^ B;
        Logic_Flag = 1'b1;
    end

    // XNOR
    4'b1001:
    begin
        ALU_OUT_Comb = ~(A ^ B);
        Logic_Flag = 1'b1;
    end

    // Equal comparison
    4'b1010:
    begin
        CMP_Flag = 1'b1;

        if (A == B)
            ALU_OUT_Comb = 32'd1;
        else
            ALU_OUT_Comb = 32'd0;
    end

    // Greater-than comparison
    4'b1011:
    begin
        CMP_Flag = 1'b1;

        if (A > B)
            ALU_OUT_Comb = 32'd2;
        else
            ALU_OUT_Comb = 32'd0;
    end

    // Less-than comparison
    4'b1100:
    begin
        CMP_Flag = 1'b1;

        if (A < B)
            ALU_OUT_Comb = 32'd3;
        else
            ALU_OUT_Comb = 32'd0;
    end

    // Right shift A
    4'b1101:
    begin
        Shift_Flag = 1'b1;
        ALU_OUT_Comb = A >> 1;
    end

    // Left shift A
    4'b1110:
    begin
        Shift_Flag = 1'b1;
        ALU_OUT_Comb = A << 1;
    end

    // No operation
    default:
    begin
        ALU_OUT_Comb = 32'b0;
    end

    endcase

end

endmodule