`timescale 1ns/1ps

module MemoriaDatos_tb;
    reg clk = 0;
    reg reset, MemRead, MemWrite;
    reg [31:0] direccion, dato_escritura;
    wire [31:0] dato_lectura;
    wire direccion_valida;

    MemoriaDatos dut (
        .clk(clk), .reset(reset), .txtRead(MemRead), .txtWrite(MemWrite),
        .direccion(direccion), .dato_escritura(dato_escritura),
        .dato_lectura(dato_lectura), .direccion_valida(direccion_valida)
    );

    always #5 clk = ~clk;

    task comprobar;
        input [31:0] esperado;
        input valida;
        begin
            if (dato_lectura !== esperado || direccion_valida !== valida) begin
                $display("FAIL: MemoriaDatos_tb. Direccion=%0d esperado=%08h/%b observado=%08h/%b",
                         direccion, esperado, valida, dato_lectura, direccion_valida);
                $finish;
            end
        end
    endtask

    initial begin
        reset = 1;
        MemRead = 1;
        MemWrite = 0;
        direccion = 16;
        dato_escritura = 32'h00008007;
        @(posedge clk);
        #1;
        comprobar(0, 1'b1);

        reset = 0;
        MemWrite = 1;
        #1;
        comprobar(0, 1'b1); 
        @(posedge clk);
        #1;
        MemWrite = 0;
        comprobar(32'h00008007, 1'b1);

        MemRead = 0;
        #1;
        comprobar(0, 1'b1); // llectura deshabilitada.

        MemRead = 1;
        MemWrite = 1;
        dato_escritura = 32'hdeadbeef;
        direccion = 17; 
        @(posedge clk);
        #1;
        comprobar(0, 1'b0);

        direccion = 272; // Comparte el índice pero queda fuera de RAM.
        @(posedge clk);
        #1;
        comprobar(0, 1'b0);

        MemWrite = 0;
        direccion = 16;
        #1;
        comprobar(32'h00008007, 1'b1); // Ambos intentos fueron rechazados.
        $display("PASS: MemoriaDatos_tb");
        $finish;
    end
endmodule
