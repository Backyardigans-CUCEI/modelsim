`timescale 1ns/1ps

module MUX #(
    parameter ANCHO = 32
) (
    input wire sel,
    input wire [ANCHO-1:0] op1,
    input wire [ANCHO-1:0] op2,
    output wire [ANCHO-1:0] salida
);
    assign salida = sel ? op2 : op1;
endmodule
