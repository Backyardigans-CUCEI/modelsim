`timescale 1ns/1ps

module tb_mem_instrucciones;
    reg  [31:0] dir_byte;
    wire [31:0] instruccion;

    mem_instrucciones duv (
        .dir_byte    (dir_byte),
        .instruccion (instruccion)
    );

    initial begin
        $display("=== Prueba Unitaria: Memoria de Instrucciones (ROM) ===");
        dir_byte = 32'd0;  #10;
        $display("PC=0  (palabra 0) -> inst=%b", instruccion);

        dir_byte = 32'd4;  #10;
        $display("PC=4  (palabra 1) -> inst=%b", instruccion);

        dir_byte = 32'd12; #10;
        $display("PC=12 (palabra 3) -> inst=%b", instruccion);

        dir_byte = 32'd80; #10;
        $display("PC=80 (palabra 20)-> inst=%b", instruccion);
        $stop;
    end
endmodule