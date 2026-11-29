`timescale 1ns/1ps

module ALU (
    input wire [31:0] A,
    input wire [31:0] B,
    input wire [2:0] AluControl,
    output reg [31:0] resultado,
    output wire ZF
);
    always @(*) begin
        case (AluControl)
            3'b000: resultado = A & B;
            3'b001: resultado = A | B;
            3'b010: resultado = A + B;
            3'b110: resultado = A - B;
            3'b111: resultado = ($signed(A) < $signed(B)) ? 32'd1 : 32'd0;
            default: resultado = 32'b0;
        endcase
    end

    assign ZF = (resultado == 32'b0);
endmodule
