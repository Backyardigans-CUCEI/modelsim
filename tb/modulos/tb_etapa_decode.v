`timescale 1ns/1ps

module tb_etapa_decode;
    reg         clk;
    reg         reset;
    reg  [31:0] instruccion;
    reg  [31:0] dato_wb;
    wire [31:0] dr1, dr2, imm_ext;
    wire [5:0]  funct;
    wire        Jump, Branch, MemRead, MemtoReg, memWrite, AluSrc;
    wire [2:0]  AluOP;

    etapa_decode duv (
        .clk         (clk),
        .reset       (reset),
        .instruccion (instruccion),
        .dato_wb     (dato_wb),
        .dr1         (dr1),
        .dr2         (dr2),
        .imm_ext     (imm_ext),
        .funct       (funct),
        .Jump        (Jump),
        .Branch      (Branch),
        .MemRead     (MemRead),
        .MemtoReg    (MemtoReg),
        .AluOP       (AluOP),
        .memWrite    (memWrite),
        .AluSrc      (AluSrc)
    );

    always #10 clk = ~clk;

    initial begin
        $display("=== Prueba Unitaria: Etapa Decode ===");
        clk = 1'b0; reset = 1'b1; instruccion = 32'd0; dato_wb = 32'd0;
        #15;
        reset = 1'b0;

        // 1. Decodificar addi $t0 ($8), $zero ($0), 10 y escribir 10 en $t0
        instruccion = 32'b001000_00000_01000_0000000000001010;
        dato_wb     = 32'd10;
        @(posedge clk); #1;
        $display("addi -> imm_ext=%0d | AluSrc=%b | AluOP=%b", imm_ext, AluSrc, AluOP);

        // 2. Decodificar ori $t4 ($12), $t0 ($8), 0x80F0 (debe leer DR1=10 y extender con ceros)
        instruccion = 32'b001101_01000_01100_1000000011110000;
        dato_wb     = 32'h000080FA;
        @(posedge clk); #1;
        $display("ori  -> DR1=%0d (Esp: 10) | imm_ext=%h (Esp: 000080f0)", dr1, imm_ext);

        // 3. Decodificar add $t2 ($10), $t0 ($8), $t4 ($12) (Tipo R)
        instruccion = 32'b000000_01000_01100_01010_00000_100000;
        #5;
        $display("add  -> DR1=%0d | DR2=%h | funct=%b | AluSrc=%b", dr1, dr2, funct, AluSrc);
        $stop;
    end
endmodule