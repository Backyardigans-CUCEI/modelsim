`timescale 1ns/1ps

module tb_etapa_execute;
    reg  [31:0] pc_mas_4, dr1, dr2, imm_ext;
    reg  [5:0]  funct;
    reg  [2:0]  AluOP;
    reg         AluSrc;
    wire [31:0] alu_res, dir_branch;
    wire        zf;

    etapa_execute duv (
        .pc_mas_4   (pc_mas_4),
        .dr1        (dr1),
        .dr2        (dr2),
        .imm_ext    (imm_ext),
        .funct      (funct),
        .AluOP      (AluOP),
        .AluSrc     (AluSrc),
        .alu_res    (alu_res),
        .zf         (zf),
        .dir_branch (dir_branch)
    );

    initial begin
        $display("=== Prueba Unitaria: Etapa Execute ===");
        pc_mas_4 = 32'd68;
        dr1      = 32'd10;
        dr2      = 32'd5;
        imm_ext  = 32'd2;

        // 1. Tipo R: add (AluSrc=0 usa dr2)
        AluSrc = 1'b0; AluOP = 3'b010; funct = 6'b100000; #10;
        $display("ADD R-type -> alu_res=%0d (Esp: 15) | ZF=%b", alu_res, zf);

        // 2. Tipo I: addi (AluSrc=1 usa imm_ext)
        AluSrc = 1'b1; AluOP = 3'b000; #10;
        $display("ADDI       -> alu_res=%0d (Esp: 12) | ZF=%b", alu_res, zf);

        // 3. Branch igual: dr1 == dr2 -> ZF=1 y dir_branch = 68 + (2*4) = 76
        dr2 = 32'd10; AluSrc = 1'b0; AluOP = 3'b001; #10;
        $display("BEQ igual  -> alu_res=%0d | ZF=%b (Esp: 1) | dir_branch=%0d (Esp: 76)",
                 alu_res, zf, dir_branch);
        $stop;
    end
endmodule