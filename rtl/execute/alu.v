// alu de 32 bits
module alu (
    input  wire [31:0] A,
    input  wire [31:0] B,
    input  wire [3:0]  alu_ctrl,
    output reg  [31:0] resultado,
    output wire        zf
);
    always @(*) begin
        case (alu_ctrl)
            4'b0000: resultado = A & B;                                 // AND
            4'b0001: resultado = A | B;                                 // OR
            4'b0010: resultado = A + B;                                 // ADD
            4'b0110: resultado = A - B;                                 // SUB
            4'b0111: resultado = ($signed(A) < $signed(B)) ? 32'd1 : 32'd0; // SLT con signo
            default: resultado = 32'd0;
        endcase
    end

    // ZF vale 1 unicamente cuando el resultado es cero
    assign zf = (resultado == 32'd0);
endmodule