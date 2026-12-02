`timescale 1ns/1ps

module tb_pc;
    reg         clk;
    reg         reset;
    reg  [31:0] pc_next;
    wire [31:0] pc_actual;

    pc duv (
        .clk       (clk),
        .reset     (reset),
        .pc_next   (pc_next),
        .pc_actual (pc_actual)
    );

    always #10 clk = ~clk;

    initial begin
        $display("=== Prueba Unitaria: Contador de Programa (PC) ===");
        clk     = 1'b0;
        reset   = 1'b1;
        pc_next = 32'd4;
        #15;
        $display("Con reset=1 -> pc_actual=%0d (Esp: 0)", pc_actual);

        reset = 1'b0;
        @(posedge clk); #1;
        $display("Flanco 1    -> pc_actual=%0d (Esp: 4)", pc_actual);

        pc_next = 32'd8;
        @(posedge clk); #1;
        $display("Flanco 2    -> pc_actual=%0d (Esp: 8)", pc_actual);

        pc_next = 32'd80; // Simula salto
        @(posedge clk); #1;
        $display("Flanco 3    -> pc_actual=%0d (Esp: 80)", pc_actual);
        $stop;
    end
endmodule