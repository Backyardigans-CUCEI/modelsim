`timescale 1ns/1ps

module BancoRegistros_tb;
    reg clk = 0;
    reg reset, RegWrite;
    reg [4:0] AR1, AR2, AW;
    reg [31:0] DW;
    wire [31:0] DR1, DR2;

    BancoRegistros dut (
        .clk(clk), .reset(reset), .RegWrite(RegWrite),
        .AR1(AR1), .AR2(AR2), .AW(AW), .DW(DW), .DR1(DR1), .DR2(DR2)
    );

    always #5 clk = ~clk;

    task comprobar;
        input [31:0] esperado_1, esperado_2;
        begin
            if (DR1 !== esperado_1 || DR2 !== esperado_2) begin
                $display("FAIL: BancoRegistros_tb. Esperado=%08h/%08h observado=%08h/%08h",
                         esperado_1, esperado_2, DR1, DR2);
                $finish;
            end
        end
    endtask

    initial begin
        reset = 1;
        RegWrite = 0;
        AR1 = 5'd3;
        AR2 = 5'd0;
        AW = 5'd3;
        DW = 32'd17;
        @(posedge clk);
        #1;
        comprobar(0, 0);

        reset = 0;
        RegWrite = 1;
        #1;
        comprobar(0, 0); // Escribir requiere flanco.
        @(posedge clk);
        #1;
        comprobar(17, 0);

        AW = 5'd0;
        DW = 32'd99;
        @(posedge clk);
        #1;
        comprobar(17, 0); // $zero sigue en cero.

        RegWrite = 0;
        AW = 5'd3;
        @(posedge clk);
        #1;
        comprobar(17, 0); // Con RegWrite=0 se conserva el dato.
        $display("PASS: BancoRegistros_tb");
        $finish;
    end
endmodule
