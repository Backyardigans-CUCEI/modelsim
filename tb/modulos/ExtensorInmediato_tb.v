`timescale 1ns/1ps

module ExtensorInmediato_tb;
    reg [15:0] inmediato;
    reg ExtZero;
    wire [31:0] extendido;

    ExtensorInmediato dut (.inmediato(inmediato), .ExtZero(ExtZero), .extendido(extendido));

    task probar;
        input [15:0] dato;
        input con_ceros;
        input [31:0] esperado;
        begin
            inmediato = dato;
            ExtZero = con_ceros;
            #1;
            if (extendido !== esperado) begin
                $display("FAIL: ExtensorInmediato_tb. ExtZero=%b inmediato=%04h esperado=%08h observado=%08h",
                         ExtZero, inmediato, esperado, extendido);
                $finish;
            end
        end
    endtask

    initial begin
        probar(16'h0007, 1'b0, 32'h00000007);
        probar(16'hfffd, 1'b0, 32'hfffffffd); // -3 con signo.
        probar(16'h8001, 1'b1, 32'h00008001); // Mismo bit 15, extensión con ceros.
        probar(16'h8001, 1'b0, 32'hffff8001); // Extensión con signo.
        $display("PASS: ExtensorInmediato_tb");
        $finish;
    end
endmodule
