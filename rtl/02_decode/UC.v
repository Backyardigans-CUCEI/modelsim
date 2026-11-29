`timescale 1ns/1ps

module UC (
    input wire [5:0] Opcode,
    output reg RegDst,
    output reg Branch,
    output reg MemRead,
    output reg MemtoReg,
    output reg [2:0] AluOP,
    output reg MemWrite,
    output reg AluSrc,
    output reg RegWrite,
    output reg Jump,
    output reg ExtZero
);
    always @(*) begin
        RegDst   = 1'b0;
        Branch   = 1'b0;
        MemRead  = 1'b0;
        MemtoReg = 1'b0;
        AluOP    = 3'b000; // suma
        MemWrite = 1'b0;
        AluSrc   = 1'b0;
        RegWrite = 1'b0;
        Jump     = 1'b0;
        ExtZero  = 1'b0;

        case (Opcode)
            6'b000000: begin // add, sub, slt, or, and
                RegDst   = 1'b1;
                AluOP    = 3'b010; // decodificar funct
                RegWrite = 1'b1;
            end
            6'b001000: begin // addi
                AluSrc   = 1'b1;
                RegWrite = 1'b1;
            end
            6'b001010: begin // slti
                AluSrc   = 1'b1;
                RegWrite = 1'b1;
                AluOP    = 3'b011;
            end
            6'b001100: begin // andi
                AluSrc   = 1'b1;
                RegWrite = 1'b1;
                ExtZero  = 1'b1;
                AluOP    = 3'b100;
            end
            6'b001101: begin // ori
                AluSrc   = 1'b1;
                RegWrite = 1'b1;
                ExtZero  = 1'b1;
                AluOP    = 3'b101;
            end
            6'b101011: begin // sw
                AluSrc   = 1'b1;
                MemWrite = 1'b1;
            end
            6'b100011: begin // lw
                AluSrc   = 1'b1;
                MemRead  = 1'b1;
                MemtoReg = 1'b1;
                RegWrite = 1'b1;
            end
            6'b000100: begin // beq
                Branch = 1'b1;
                AluOP  = 3'b001; // resta
            end
            6'b000010: begin // j
                Jump = 1'b1;
            end
            default: begin
                // Los valores iniciales deshabilitan las escrituras.
            end
        endcase
    end
endmodule
