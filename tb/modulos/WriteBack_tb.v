`timescale 1ns/1ps

module WriteBack_tb;
    reg MemtoReg;
    reg [31:0] resultado_alu, dato_memoria;
    wire [31:0] dato_wb;

    WriteBack dut (
        .MemtoReg(MemtoReg), .resultado_alu(resultado_alu),
        .dato_memoria(dato_memoria), .dato_wb(dato_wb)
    );

    task comprobar;
        input [31:0] esperado;
        begin
            #1;
            if (dato_wb !== esperado) begin
                $display("FAIL: WriteBack_tb. MemtoReg=%b esperado=%08h observado=%08h",
                         MemtoReg, esperado, dato_wb);
                $finish;
            end
        end
    endtask

    initial begin
        resultado_alu = 32'd16;
        dato_memoria = 32'h00008007;
        MemtoReg = 0;
        comprobar(32'd16);
        MemtoReg = 1;
        comprobar(32'h00008007);
        $display("PASS: WriteBack_tb");
        $finish;
    end
endmodule
