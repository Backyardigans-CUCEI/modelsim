`timescale 1ns/1ps

module ControlALU_tb;
    reg [2:0] AluOP;
    reg [5:0] funct;
    wire [2:0] AluControl;
    wire OperacionValida;

    ControlALU dut (
        .AluOP(AluOP), .funct(funct), .AluControl(AluControl),
        .OperacionValida(OperacionValida)
    );

    task probar;
        input [2:0] aluop;
        input [5:0] funcion;
        input [2:0] esperado;
        input valida;
        begin
            AluOP = aluop;
            funct = funcion;
            #1;
            if (AluControl !== esperado || OperacionValida !== valida) begin
                $display("FAIL: ControlALU_tb. AluOP=%b funct=%b esperado=%b/%b observado=%b/%b",
                         AluOP, funct, esperado, valida, AluControl, OperacionValida);
                $finish;
            end
        end
    endtask

    initial begin
        probar(3'b010, 6'b100000, 3'b010, 1'b1); // add
        probar(3'b010, 6'b100010, 3'b110, 1'b1); // sub
        probar(3'b010, 6'b101010, 3'b111, 1'b1); // slt
        probar(3'b010, 6'b100101, 3'b001, 1'b1); // or
        probar(3'b010, 6'b100100, 3'b000, 1'b1); // and
        probar(3'b000, 6'b000000, 3'b010, 1'b1); // addi, lw, sw
        probar(3'b001, 6'b000000, 3'b110, 1'b1); // beq
        probar(3'b011, 6'b000000, 3'b111, 1'b1); // slti
        probar(3'b100, 6'b000000, 3'b000, 1'b1); // andi
        probar(3'b101, 6'b000000, 3'b001, 1'b1); // ori
        probar(3'b010, 6'b111111, 3'b010, 1'b0); // 
        $display("PASS: ControlALU_tb");
        $finish;
    end
endmodule
