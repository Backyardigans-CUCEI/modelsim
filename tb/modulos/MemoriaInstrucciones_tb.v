`timescale 1ns/1ps

module MemoriaInstrucciones_tb;
    reg [31:0] direccion;
    wire [31:0] instruccion;

    MemoriaInstrucciones dut (.direccion(direccion), .instruccion(instruccion));

    task probar;
        input [31:0] direccion_byte, esperado;
        begin
            direccion = direccion_byte;
            #1;
            if (instruccion !== esperado) begin
                $display("FAIL: MemoriaInstrucciones_tb. PC=%0d esperado=%08h observado=%08h",
                         direccion, esperado, instruccion);
                $finish;
            end
        end
    endtask

    initial begin
        probar(0,   32'h20010007); // Primera palabra del programa.
        probar(4,   32'h2002fffd); // PC 4 elige la segunda palabra.
        probar(88,  32'h08000018); // j fin.
        probar(2,   32'h00000000); // Dirección desalineada.
        probar(256, 32'h00000000); // Fuera de la ROM.
        $display("PASS: MemoriaInstrucciones_tb");
        $finish;
    end
endmodule
