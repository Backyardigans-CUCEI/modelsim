`timescale 1ns/1ps

module MemoriaDatos (
    input wire clk,
    input wire reset,
    input wire MemRead,
    input wire MemWrite,
    input wire [31:0] direccion,
    input wire [31:0] dato_escritura,
    output wire [31:0] dato_lectura,
    output wire direccion_valida
);
    reg [31:0] memoria [0:63];
    wire [5:0] indice_palabra;
    integer i;

    assign indice_palabra = direccion[7:2];
    assign direccion_valida = (direccion[31:8] == 24'b0)
                            && (direccion[1:0] == 2'b00);
    assign dato_lectura = (MemRead && direccion_valida) ? memoria[indice_palabra]
                                                       : 32'b0;

    always @(posedge clk) begin
        if (reset) begin
            for (i = 0; i < 64; i = i + 1)
                memoria[i] <= 32'b0;
        end else if (MemWrite && direccion_valida) begin
            memoria[indice_palabra] <= dato_escritura;
        end
    end
endmodule
