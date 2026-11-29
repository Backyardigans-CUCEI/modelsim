`timescale 1ns/1ps

module ControlALU (
    input wire [2:0] AluOP,
    input wire [5:0] funct,
    output reg [2:0] AluControl,
    output reg OperacionValida
);
    always @(*) begin
        AluControl = 3'b010; // ADD
        OperacionValida = 1'b1;

        case (AluOP)
            3'b000: AluControl = 3'b010; // ADD
            3'b001: AluControl = 3'b110; // SUB
            3'b010: begin
                case (funct)
                    6'b100000: AluControl = 3'b010; // add
                    6'b100010: AluControl = 3'b110; // sub
                    6'b101010: AluControl = 3'b111; // slt
                    6'b100101: AluControl = 3'b001; // or
                    6'b100100: AluControl = 3'b000; // and
                    default: OperacionValida = 1'b0;
                endcase
            end
            3'b011: AluControl = 3'b111; // SLT
            3'b100: AluControl = 3'b000; // AND
            3'b101: AluControl = 3'b001; // OR
            default: OperacionValida = 1'b0;
        endcase
    end
endmodule
