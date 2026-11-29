`timescale 1ns/1ps

module UC_tb;
    reg [5:0] Opcode;
    wire RegDst, Branch, MemRead, MemtoReg, MemWrite, AluSrc, RegWrite, Jump, ExtZero;
    wire [2:0] AluOP;
    wire [8:0] controles;

    UC dut (
        .Opcode(Opcode), .RegDst(RegDst), .Branch(Branch), .MemRead(MemRead),
        .MemtoReg(MemtoReg), .AluOP(AluOP), .MemWrite(MemWrite), .AluSrc(AluSrc),
        .RegWrite(RegWrite), .Jump(Jump), .ExtZero(ExtZero)
    );
    assign controles = {RegDst, AluSrc, RegWrite, MemRead, MemWrite,
                        MemtoReg, Branch, Jump, ExtZero};

    task probar;
        input [5:0] codigo;
        input [8:0] controles_esperados;
        input [2:0] aluop_esperado;
        begin
            Opcode = codigo;
            #1;
            if (controles !== controles_esperados || AluOP !== aluop_esperado) begin
                $display("FAIL: UC_tb. Opcode=%b esperado=%b/%b observado=%b/%b",
                         Opcode, controles_esperados, aluop_esperado, controles, AluOP);
                $finish;
            end
        end
    endtask

    initial begin
        // RegDst AluSrc RegWrite | MemRead MemWrite MemtoReg | Branch Jump ExtZero
        probar(6'b000000, 9'b101_000_000, 3'b010); // Tipo R
        probar(6'b001000, 9'b011_000_000, 3'b000); // addi
        probar(6'b001010, 9'b011_000_000, 3'b011); // slti
        probar(6'b001100, 9'b011_000_001, 3'b100); // andi
        probar(6'b001101, 9'b011_000_001, 3'b101); // ori
        probar(6'b101011, 9'b010_010_000, 3'b000); // sw
        probar(6'b100011, 9'b011_101_000, 3'b000); // lw
        probar(6'b000100, 9'b000_000_100, 3'b001); // beq
        probar(6'b000010, 9'b000_000_010, 3'b000); // j
        probar(6'b111111, 9'b000_000_000, 3'b000); // Opcode desconocido
        $display("PASS: UC_tb");
        $finish;
    end
endmodule
