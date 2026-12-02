`timescale 1ns/1ps

module tb_alu;
    reg  [31:0] A, B;
    reg  [3:0]  alu_ctrl;
    wire [31:0] resultado;
    wire        zf;

    alu duv (
        .A         (A),
        .B         (B),
        .alu_ctrl  (alu_ctrl),
        .resultado (resultado),
        .zf        (zf)
    );

    initial begin
        $display("=== Prueba Unitaria: ALU 32 bits ===");
        A = 32'd15; B = 32'd10;
        alu_ctrl = 4'b0010; #10; // ADD -> 25
        $display("ADD: %0d + %0d = %0d (ZF=%b)", A, B, resultado, zf);

        alu_ctrl = 4'b0110; #10; // SUB -> 5
        $display("SUB: %0d - %0d = %0d (ZF=%b)", A, B, resultado, zf);

        A = 32'd10; B = 32'd10;
        alu_ctrl = 4'b0110; #10; // SUB iguales -> 0, ZF=1
        $display("SUB iguales: %0d - %0d = %0d (ZF=%b)", A, B, resultado, zf);

        A = -32'sd5; B = 32'sd10;
        alu_ctrl = 4'b0111; #10; // SLT con signo: -5 < 10 -> 1
        $display("SLT (-5 < 10): res=%0d (ZF=%b)", resultado, zf);
        $stop;
    end
endmodule