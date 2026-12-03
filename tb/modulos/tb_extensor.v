`timescale 1ns/1ps

module tb_extensor;
    reg  [15:0] imm16;
    reg         ExtOp;
    wire [31:0] imm32;

    extensor duv (
        .imm16 (imm16),
        .ExtOp (ExtOp),
        .imm32 (imm32)
    );

    initial begin
        $display("=== Prueba Unitaria: Extensor de Inmediato ===");
        // Positivo (bit 15 = 0)
        imm16 = 16'h000A; ExtOp = 1'b0; #10;
        $display("Positivo Sign-Ext -> %h (Esp: 0000000a)", imm32);

        // Negativo -5 (bit 15 = 1) con extension con signo (ExtOp=0)
        imm16 = 16'hFFFB; ExtOp = 1'b0; #10;
        $display("Negativo Sign-Ext -> %h (Esp: fffffffb)", imm32);

        // Bit 15 = 1 con extension con ceros (ExtOp=1, para andi/ori)
        imm16 = 16'h80F0; ExtOp = 1'b1; #10;
        $display("Bit15=1  Zero-Ext -> %h (Esp: 000080f0)", imm32);
        $stop;
    end
endmodule