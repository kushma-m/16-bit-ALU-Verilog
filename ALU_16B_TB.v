`timescale 1us/1ns

module ALU_16B_TB ();

// Testbench inputs
reg [15:0] A_TB;
reg [15:0] B_TB;
reg [3:0] ALU_FUN_TB;
reg CLK_TB;

// Testbench outputs
wire Carry_Flag_TB;
wire Arith_Flag_TB;
wire Logic_Flag_TB;
wire CMP_Flag_TB;
wire Shift_Flag_TB;
wire DivZero_Flag_TB;
wire [31:0] ALU_OUT_TB;

// Concatenation of operation flags
wire [3:0] Flags;

// Clock period = 10 microseconds
parameter CLK_PERIOD = 10;

// Concatenate flags
assign Flags = {
    Arith_Flag_TB,
    Logic_Flag_TB,
    CMP_Flag_TB,
    Shift_Flag_TB
};

// Test cases
initial
begin

    // Initial clock value
    CLK_TB = 1'b0;

    $display("******** ALU TESTING STARTED ********");

    // TEST CASE 1: Addition without carry
    $display("*** TEST CASE 1: ADDITION WITHOUT CARRY ***");

    A_TB = 16'd15;
    B_TB = 16'd10;
    ALU_FUN_TB = 4'b0000;

    #CLK_PERIOD;

    if (ALU_OUT_TB == 32'd25 &&
        Carry_Flag_TB == 1'b0 &&
        Flags == 4'd8)
        $display("ADDITION WITHOUT CARRY PASSED");
    else
        $display("ADDITION WITHOUT CARRY FAILED");


    // TEST CASE 2: Addition with carry
    $display("*** TEST CASE 2: ADDITION WITH CARRY ***");

    A_TB = 16'hFFF2;
    B_TB = 16'h000F;
    ALU_FUN_TB = 4'b0000;

    #CLK_PERIOD;

    if (ALU_OUT_TB == 32'h00000001 &&
        Carry_Flag_TB == 1'b1 &&
        Flags == 4'd8)
        $display("ADDITION WITH CARRY PASSED");
    else
        $display("ADDITION WITH CARRY FAILED");


    // TEST CASE 3: Subtraction without borrow
    $display("*** TEST CASE 3: SUBTRACTION WITHOUT BORROW ***");

    A_TB = 16'd15;
    B_TB = 16'd10;
    ALU_FUN_TB = 4'b0001;

    #CLK_PERIOD;

    if (ALU_OUT_TB == 32'd5 &&
        Carry_Flag_TB == 1'b0 &&
        Flags == 4'd8)
        $display("SUBTRACTION WITHOUT BORROW PASSED");
    else
        $display("SUBTRACTION WITHOUT BORROW FAILED");


    // TEST CASE 4: Subtraction with borrow
    $display("*** TEST CASE 4: SUBTRACTION WITH BORROW ***");

    A_TB = 16'd5;
    B_TB = 16'd10;
    ALU_FUN_TB = 4'b0001;

    #CLK_PERIOD;

    if (ALU_OUT_TB == 32'h0000FFFB &&
        Carry_Flag_TB == 1'b1 &&
        Flags == 4'd8)
        $display("SUBTRACTION WITH BORROW PASSED");
    else
        $display("SUBTRACTION WITH BORROW FAILED");


    // TEST CASE 5: Multiplication
    $display("*** TEST CASE 5: MULTIPLICATION ***");

    A_TB = 16'd15;
    B_TB = 16'd10;
    ALU_FUN_TB = 4'b0010;

    #CLK_PERIOD;

    if (ALU_OUT_TB == 32'd150 &&
        Flags == 4'd8)
        $display("MULTIPLICATION PASSED");
    else
        $display("MULTIPLICATION FAILED");


    // TEST CASE 6: Division
    $display("*** TEST CASE 6: DIVISION ***");

    A_TB = 16'd15;
    B_TB = 16'd10;
    ALU_FUN_TB = 4'b0011;

    #CLK_PERIOD;

    if (ALU_OUT_TB == 32'd1 &&
        DivZero_Flag_TB == 1'b0 &&
        Flags == 4'd8)
        $display("DIVISION PASSED");
    else
        $display("DIVISION FAILED");


    // TEST CASE 7: AND
    $display("*** TEST CASE 7: ANDING ***");

    A_TB = 16'b1001;
    B_TB = 16'b0011;
    ALU_FUN_TB = 4'b0100;

    #CLK_PERIOD;

    if (ALU_OUT_TB == 32'd1 &&
        Flags == 4'd4)
        $display("ANDING PASSED");
    else
        $display("ANDING FAILED");


    // TEST CASE 8: OR
    $display("*** TEST CASE 8: ORING ***");

    A_TB = 16'b1001;
    B_TB = 16'b0011;
    ALU_FUN_TB = 4'b0101;

    #CLK_PERIOD;

    if (ALU_OUT_TB == 32'd11 &&
        Flags == 4'd4)
        $display("ORING PASSED");
    else
        $display("ORING FAILED");


    // TEST CASE 9: NAND
    $display("*** TEST CASE 9: NANDING ***");

    A_TB = 16'b1001;
    B_TB = 16'b0011;
    ALU_FUN_TB = 4'b0110;

    #CLK_PERIOD;

    if (ALU_OUT_TB == 32'hFFFFFFFE &&
        Flags == 4'd4)
        $display("NANDING PASSED");
    else
        $display("NANDING FAILED");


    // TEST CASE 10: NOR
    $display("*** TEST CASE 10: NORING ***");

    A_TB = 16'b1001;
    B_TB = 16'b0011;
    ALU_FUN_TB = 4'b0111;

    #CLK_PERIOD;

    if (ALU_OUT_TB == 32'hFFFFFFF4 &&
        Flags == 4'd4)
        $display("NORING PASSED");
    else
        $display("NORING FAILED");


    // TEST CASE 11: XOR
    $display("*** TEST CASE 11: XORING ***");

    A_TB = 16'b1001;
    B_TB = 16'b0011;
    ALU_FUN_TB = 4'b1000;

    #CLK_PERIOD;

    if (ALU_OUT_TB == 32'd10 &&
        Flags == 4'd4)
        $display("XORING PASSED");
    else
        $display("XORING FAILED");


    // TEST CASE 12: XNOR
    $display("*** TEST CASE 12: XNORING ***");

    A_TB = 16'b1001;
    B_TB = 16'b0011;
    ALU_FUN_TB = 4'b1001;

    #CLK_PERIOD;

    if (ALU_OUT_TB == 32'hFFFFFFF5 &&
        Flags == 4'd4)
        $display("XNORING PASSED");
    else
        $display("XNORING FAILED");


    // TEST CASE 13: Equal comparison
    $display("*** TEST CASE 13: CMP_EQ ***");

    A_TB = 16'd9;
    B_TB = 16'd3;
    ALU_FUN_TB = 4'b1010;

    #CLK_PERIOD;

    if (ALU_OUT_TB == 32'd0 &&
        Flags == 4'd2)
        $display("CMP_EQ PASSED");
    else
        $display("CMP_EQ FAILED");


    // TEST CASE 14: Greater-than comparison
    $display("*** TEST CASE 14: CMP_GR ***");

    A_TB = 16'd9;
    B_TB = 16'd3;
    ALU_FUN_TB = 4'b1011;

    #CLK_PERIOD;

    if (ALU_OUT_TB == 32'd2 &&
        Flags == 4'd2)
        $display("CMP_GR PASSED");
    else
        $display("CMP_GR FAILED");


    // TEST CASE 15: Less-than comparison
    $display("*** TEST CASE 15: CMP_SM ***");

    A_TB = 16'd9;
    B_TB = 16'd3;
    ALU_FUN_TB = 4'b1100;

    #CLK_PERIOD;

    if (ALU_OUT_TB == 32'd0 &&
        Flags == 4'd2)
        $display("CMP_SM PASSED");
    else
        $display("CMP_SM FAILED");


    // TEST CASE 16: Right shift A
    $display("*** TEST CASE 16: RIGHT SHIFT ***");

    A_TB = 16'b1001;
    B_TB = 16'b0011;
    ALU_FUN_TB = 4'b1101;

    #CLK_PERIOD;

    if (ALU_OUT_TB == 32'd4 &&
        Flags == 4'd1)
        $display("RIGHT SHIFT PASSED");
    else
        $display("RIGHT SHIFT FAILED");


    // TEST CASE 17: Left shift A
    $display("*** TEST CASE 17: LEFT SHIFT ***");

    A_TB = 16'b1001;
    B_TB = 16'b0011;
    ALU_FUN_TB = 4'b1110;

    #CLK_PERIOD;

    if (ALU_OUT_TB == 32'd18 &&
        Flags == 4'd1)
        $display("LEFT SHIFT PASSED");
    else
        $display("LEFT SHIFT FAILED");


    // TEST CASE 18: No operation
    $display("*** TEST CASE 18: NO FUNCTION ***");

    A_TB = 16'b1001;
    B_TB = 16'b0011;
    ALU_FUN_TB = 4'b1111;

    #CLK_PERIOD;

    if (ALU_OUT_TB == 32'd0 &&
        Flags == 4'd0 &&
        DivZero_Flag_TB == 1'b0)
        $display("NO FUNCTION PASSED");
    else
        $display("NO FUNCTION FAILED");


    // TEST CASE 19: Full 32-bit multiplication
    $display("*** TEST CASE 19: 32-BIT MULTIPLICATION ***");

    A_TB = 16'hFFFF;
    B_TB = 16'hFFFF;
    ALU_FUN_TB = 4'b0010;

    #CLK_PERIOD;

    if (ALU_OUT_TB == 32'd4294836225 &&
        Flags == 4'd8)
        $display("32-BIT MULTIPLICATION PASSED");
    else
        $display("32-BIT MULTIPLICATION FAILED");


    // TEST CASE 20: Division by zero
    $display("*** TEST CASE 20: DIVISION BY ZERO ***");

    A_TB = 16'd15;
    B_TB = 16'd0;
    ALU_FUN_TB = 4'b0011;

    #CLK_PERIOD;

    if (ALU_OUT_TB == 32'd0 &&
        DivZero_Flag_TB == 1'b1 &&
        Flags == 4'd8)
        $display("DIVISION BY ZERO PASSED");
    else
        $display("DIVISION BY ZERO FAILED");


    $display("******** ALU TESTING COMPLETED ********");

    #100 $finish;

end


// Clock generator: 100 KHz
always #(CLK_PERIOD/2)
    CLK_TB = ~CLK_TB;


// Design Under Test instantiation
ALU_16B DUT (

    .A(A_TB),
    .B(B_TB),
    .ALU_FUN(ALU_FUN_TB),
    .CLK(CLK_TB),

    .Arith_Flag(Arith_Flag_TB),
    .Carry_Flag(Carry_Flag_TB),
    .Logic_Flag(Logic_Flag_TB),
    .CMP_Flag(CMP_Flag_TB),
    .Shift_Flag(Shift_Flag_TB),
    .DivZero_Flag(DivZero_Flag_TB),

    .ALU_OUT(ALU_OUT_TB)

);

endmodule