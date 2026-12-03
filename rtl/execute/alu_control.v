// Control de la ALU
module alu_control (
    input  wire [2:0] AluOP,
    input  wire [5:0] funct,
    output reg  [3:0] alu_ctrl
);
    always @(*) begin
        case (AluOP)
            3'b000: alu_ctrl = 4'b0010; // Suma (lw, sw, addi)
            3'b001: alu_ctrl = 4'b0110; // Resta (beq)
            3'b011: alu_ctrl = 4'b0111; // Set Less Than (slti)
            3'b100: alu_ctrl = 4'b0000; // AND (andi)
            3'b101: alu_ctrl = 4'b0001; // OR (ori)
            3'b010: begin               // Tipo R
                case (funct)
                    6'b100000: alu_ctrl = 4'b0010; // add
                    6'b100010: alu_ctrl = 4'b0110; // sub
                    6'b100100: alu_ctrl = 4'b0000; // and
                    6'b100101: alu_ctrl = 4'b0001; // or
                    6'b101010: alu_ctrl = 4'b0111; // slt
                    default:   alu_ctrl = 4'b0010;
                endcase
            end
            default: alu_ctrl = 4'b0010;
        endcase
    end
endmodule