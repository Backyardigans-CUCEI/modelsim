`timescale 1ns/1ps

module ALU_tb;
    reg [31:0] A, B;
    reg [2:0] AluControl;
    wire [31:0] resultado;
    wire ZF;

    ALU dut (.A(A), .B(B), .AluControl(AluControl), .resultado(resultado), .ZF(ZF));

    task probar;
        input [2:0] operacion;
        input [31:0] a, b, esperado;
        input cero;
        begin
            A = a;
            B = b;
            AluControl = operacion;
            #1;
            if (resultado !== esperado || ZF !== cero) begin
                $display("FAIL: ALU_tb. Operacion=%b esperado=%08h/%b observado=%08h/%b",
                         AluControl, esperado, cero, resultado, ZF);
                $finish;
            end
        end
    endtask

    initial begin
        probar(3'b010, 32'd7, 32'hfffffffd, 32'd4, 1'b0);      // 7 + (-3)
        probar(3'b110, 32'd4, 32'd4,        32'd0, 1'b1);      // 4 - 4
        probar(3'b110, 32'd3, 32'd7,        32'hfffffffc, 1'b0); // 3 - 7
        probar(3'b111, 32'hffffffff, 32'd1, 32'd1, 1'b0);      // -1 < 1
        probar(3'b111, 32'd1, 32'hffffffff, 32'd0, 1'b1);      // 1 < -1
        probar(3'b001, 32'd5, 32'd3,        32'd7, 1'b0);      // OR
        probar(3'b000, 32'd5, 32'd3,        32'd1, 1'b0);      // AND
        $display("PASS: ALU_tb");
        $finish;
    end
endmodule
