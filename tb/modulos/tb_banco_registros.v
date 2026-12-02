`timescale 1ns/1ps

module tb_banco_registros;
    reg         clk;
    reg         reset;
    reg         en_BR;
    reg  [4:0]  AR1, AR2, AW;
    reg  [31:0] DW;
    wire [31:0] DR1, DR2;

    banco_registros duv (
        .clk   (clk),
        .reset (reset),
        .en_BR (en_BR),
        .AR1   (AR1),
        .AR2   (AR2),
        .AW    (AW),
        .DW    (DW),
        .DR1   (DR1),
        .DR2   (DR2)
    );

    always #10 clk = ~clk;

    initial begin
        $display("=== Prueba Unitaria: Banco de Registros ===");
        clk = 1'b0; reset = 1'b1; en_BR = 1'b0;
        AR1 = 5'd0; AR2 = 5'd8; AW = 5'd0; DW = 32'd0;
        #15;
        reset = 1'b0;

        // 1. Escribir 42 en $t0 ($8)
        en_BR = 1'b1; AW = 5'd8; DW = 32'd42;
        @(posedge clk); #1;
        $display("Leer $t0 ($8)  -> DR2=%0d (Esp: 42)", DR2);

        // 2. Intentar escribir 99 en $zero ($0) -> debe ignorarlo
        AW = 5'd0; DW = 32'd99;
        @(posedge clk); #1;
        $display("Leer $zero ($0)-> DR1=%0d (Esp: 0)", DR1);

        // 3. Con en_BR=0 no debe modificar $t0 ($8)
        en_BR = 1'b0; AW = 5'd8; DW = 32'd500;
        @(posedge clk); #1;
        $display("Con en_BR=0    -> DR2=%0d (Esp: 42)", DR2);
        $stop;
    end
endmodule