`timescale 1ns/1ps

module tb_uc;
    reg  [5:0] Opcode;
    wire       RegDst, Jump, Branch, MemRead, MemtoReg, memWrite, AluSrc, RegWrite, ExtOp;
    wire [2:0] AluOP;

    uc duv (
        .Opcode   (Opcode),
        .RegDst   (RegDst),
        .Jump     (Jump),
        .Branch   (Branch),
        .MemRead  (MemRead),
        .MemtoReg (MemtoReg),
        .AluOP    (AluOP),
        .memWrite (memWrite),
        .AluSrc   (AluSrc),
        .RegWrite (RegWrite),
        .ExtOp    (ExtOp)
    );

    initial begin
        $display("=== Prueba Unitaria: Unidad de Control ===");
        Opcode = 6'b000000; #10; // Tipo R
        $display("Tipo R -> RegDst=%b AluSrc=%b MemtoReg=%b RegWrite=%b AluOP=%b", RegDst, AluSrc, MemtoReg, RegWrite, AluOP);

        Opcode = 6'b100011; #10; // lw
        $display("lw     -> RegDst=%b AluSrc=%b MemtoReg=%b RegWrite=%b MemRead=%b", RegDst, AluSrc, MemtoReg, RegWrite, MemRead);

        Opcode = 6'b101011; #10; // sw
        $display("sw     -> AluSrc=%b memWrite=%b RegWrite=%b", AluSrc, memWrite, RegWrite);

        Opcode = 6'b000100; #10; // beq
        $display("beq    -> Branch=%b AluOP=%b RegWrite=%b", Branch, AluOP, RegWrite);

        Opcode = 6'b001100; #10; // andi
        $display("andi   -> AluSrc=%b ExtOp=%b AluOP=%b RegWrite=%b", AluSrc, ExtOp, AluOP, RegWrite);

        Opcode = 6'b000010; #10; // j
        $display("j      -> Jump=%b RegWrite=%b memWrite=%b", Jump, RegWrite, memWrite);
        $stop;
    end
endmodule