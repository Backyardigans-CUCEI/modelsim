`timescale 1ns/1ps

module MUX_tb;
    reg sel;
    reg [4:0] op1, op2;
    wire [4:0] salida;

    MUX #(.ANCHO(5)) dut (.sel(sel), .op1(op1), .op2(op2), .salida(salida));

    task comprobar;
        input [4:0] esperado;
        begin
            #1;
            if (salida !== esperado) begin
                $display("FAIL: MUX_tb. sel=%b esperado=%0d observado=%0d", sel, esperado, salida);
                $finish;
            end
        end
    endtask

    initial begin
        op1 = 5'd12;
        op2 = 5'd21;
        sel = 0;
        comprobar(5'd12);
        sel = 1;
        comprobar(5'd21);
        $display("PASS: MUX_tb");
        $finish;
    end
endmodule
