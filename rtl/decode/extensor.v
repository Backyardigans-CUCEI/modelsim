// Extensor 16 a 32 bits
module extensor (
    input  wire [15:0] imm16,
    input  wire        ExtOp, 
    // addi, slti, lw, sw, beq | 1 = ceros (andi, ori)
    output wire [31:0] imm32
);
    assign imm32 = ExtOp ? {16'b0, imm16} : {{16{imm16[15]}}, imm16};
endmodule