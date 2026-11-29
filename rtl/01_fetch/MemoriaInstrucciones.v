`timescale 1ns/1ps

module MemoriaInstrucciones #(
    parameter ARCHIVO = "mem/programa.mem"
) (
    input wire [31:0] direccion,
    output wire [31:0] instruccion
);
    // ROM de 64 palabras
    reg [31:0] rom [0:63];
    wire direccion_valida;

    initial $readmemb(ARCHIVO, rom);

    assign direccion_valida = (direccion[31:8] == 24'b0)
                            && (direccion[1:0] == 2'b00);
    assign instruccion = direccion_valida ? rom[direccion[7:2]] : 32'b0;
endmodule
