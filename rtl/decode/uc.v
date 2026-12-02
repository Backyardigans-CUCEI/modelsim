// unidad central ssoporta las 13 instrucciones obligatorias
module uc (
    input  wire [5:0] Opcode,
    output reg        RegDst,
    output reg        Jump,
    output reg        Branch,
    output reg        MemRead,
    output reg        MemtoReg,
    output reg  [2:0] AluOP,
    output reg        memWrite,
    output reg        AluSrc,
    output reg        RegWrite,
    output reg        ExtOp      // 0 = extension con signo, 1 = extension con ceros
);
    always @(*) begin
        // Valores seguros por defecto (evita latches)
        RegDst   = 1'b0;
        Jump     = 1'b0;
        Branch   = 1'b0;
        MemRead  = 1'b0;
        MemtoReg = 1'b0;
        AluOP    = 3'b000;
        memWrite = 1'b0;
        AluSrc   = 1'b0;
        RegWrite = 1'b0;
        ExtOp    = 1'b0;

        case (Opcode)
            6'b000000: begin // Tipo R: add, sub, slt, or, and
                RegDst   = 1'b1;
                AluOP    = 3'b010;
                RegWrite = 1'b1;
            end
            6'b100011: begin // lw
                MemRead  = 1'b1;
                MemtoReg = 1'b1;
                AluOP    = 3'b000; // Suma base + offset
                AluSrc   = 1'b1;
                RegWrite = 1'b1;
            end
            6'b101011: begin // sw
                AluOP    = 3'b000; // Suma base + offset
                memWrite = 1'b1;
                AluSrc   = 1'b1;
            end
            6'b000100: begin // beq
                Branch   = 1'b1;
                AluOP    = 3'b001; // Resta para comparar
            end
            6'b001000: begin // addi (inmediato con signo)
                AluOP    = 3'b000; // Suma
                AluSrc   = 1'b1;
                RegWrite = 1'b1;
            end
            6'b001010: begin // slti (inmediato con signo)
                AluOP    = 3'b011; // Set less than
                AluSrc   = 1'b1;
                RegWrite = 1'b1;
            end
            6'b001100: begin // andi (inmediato con ceros)
                AluOP    = 3'b100; // AND
                AluSrc   = 1'b1;
                RegWrite = 1'b1;
                ExtOp    = 1'b1;
            end
            6'b001101: begin // ori (inmediato con ceros)
                AluOP    = 3'b101; // OR
                AluSrc   = 1'b1;
                RegWrite = 1'b1;
                ExtOp    = 1'b1;
            end
            6'b000010: begin // j
                Jump     = 1'b1;
            end
            default: begin
                // Mantiene todo en 0
            end
        endcase
    end
endmodule