`timescale 1ns/1ps

module tb_mem_datos;
    reg         clk;
    reg         MemRead;
    reg         memWrite;
    reg  [31:0] dir_byte;
    reg  [31:0] write_data;
    wire [31:0] read_data;

    mem_datos duv (
        .clk        (clk),
        .MemRead    (MemRead),
        .memWrite   (memWrite),
        .dir_byte   (dir_byte),
        .write_data (write_data),
        .read_data  (read_data)
    );

    always #10 clk = ~clk;

    initial begin
        $display("=== Prueba Unitaria: Memoria de Datos (RAM) ===");
        clk = 1'b0; MemRead = 1'b1; memWrite = 1'b0;
        dir_byte = 32'd0; write_data = 32'd0; #10;
        $display("Leer RAM[0] (dir_byte=0) -> %0d (Esp: 100 desde datos_init.txt)", read_data);

        // Escribir 777 en dir_byte = 8 (RAM[2])
        MemRead = 1'b0; memWrite = 1'b1; dir_byte = 32'd8; write_data = 32'd777;
        @(posedge clk); #1;

        // Leer de vuelta dir_byte = 8
        memWrite = 1'b0; MemRead = 1'b1; #5;
        $display("Leer RAM[2] (dir_byte=8) -> %0d (Esp: 777)", read_data);
        $stop;
    end
endmodule