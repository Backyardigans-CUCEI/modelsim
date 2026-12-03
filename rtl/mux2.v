// Multiplexor 2 a 1 parametr (defecto 32 bits)
module mux2 #(
    parameter ANCHO = 32
)(
    input  wire                 sel,
    input  wire [ANCHO-1:0]     op0,
    input  wire [ANCHO-1:0]     op1,
    output reg  [ANCHO-1:0]     salida
);
    always @(*) begin
        case (sel)
            1'b0: salida = op0;
            1'b1: salida = op1;
            default: salida = op0;
        endcase
    end
endmodule