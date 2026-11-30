`timescale 1ns/1ps

module WriteBack (
    input wire MemtoReg,
    input wire [31:0] resultado_alu,
    input wire [31:0] dato_memoria,
    output wire [31:0] dato_wb
);
    // Mux1 de la diapositiva 17.
    MUX #(.ANCHO(32)) mux1 (
        .sel(MemtoReg), .op1(resultado_alu), .op2(dato_memoria), .salida(dato_wb)
    );
endmodule
