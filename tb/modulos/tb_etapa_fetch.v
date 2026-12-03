`timescale 1ns/1ps

module tb_etapa_fetch;
    reg         clk;
    reg         reset;
    reg         pc_src_branch;
    reg         jump;
    reg  [31:0] dir_branch;
    wire [31:0] pc_actual;
    wire [31:0] pc_mas_4;
    wire [31:0] instruccion;

    etapa_fetch duv (
        .clk           (clk),
        .reset         (reset),
        .pc_src_branch (pc_src_branch),
        .jump          (jump),
        .dir_branch    (dir_branch),
        .pc_actual     (pc_actual),
        .pc_mas_4      (pc_mas_4),
        .instruccion   (instruccion)
    );

    always #10 clk = ~clk;

    initial begin
        $display("=== Prueba Unitaria: Etapa Fetch ===");
        clk           = 1'b0;
        reset         = 1'b1;
        pc_src_branch = 1'b0;
        jump          = 1'b0;
        dir_branch    = 32'd32;
        #15;
        reset = 1'b0;

        // Secuencial: PC = 0 -> PC+4 = 4
        #1;
        $display("Inicio -> PC=%0d, PC+4=%0d", pc_actual, pc_mas_4);

        // Avanza a PC = 4
        @(posedge clk); #1;
        $display("Secuencial -> PC=%0d, PC+4=%0d", pc_actual, pc_mas_4);

        // Probar Branch tomado hacia dir_branch = 32
        pc_src_branch = 1'b1;
        @(posedge clk); #1;
        pc_src_branch = 1'b0;
        $display("Branch tomado -> PC=%0d (Esp: 32)", pc_actual);

        // Probar Jump
        jump = 1'b1;
        @(posedge clk); #1;
        jump = 1'b0;
        $display("Jump aplicado -> PC=%h", pc_actual);
        $stop;
    end
endmodule