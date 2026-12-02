`timescale 1ns/1ps

module tb_etapa_memory;
    reg         clk;
    reg         MemRead;
    reg         memWrite;
    reg         Branch;
    reg         zf;
    reg  [31:0] alu_res;
    reg  [31:0] dr2;
    wire [31:0] read_data;
    wire        pc_src_branch;

    etapa_memory duv (
        .clk           (clk),
        .MemRead       (MemRead),
        .memWrite      (memWrite),
        .Branch        (Branch),
        .zf            (zf),
        .alu_res       (alu_res),
        .dr2           (dr2),
        .read_data     (read_data),
        .pc_src_branch (pc_src_branch)
    );

    always #10 clk = ~clk;

    initial begin
        $display("=== Prueba Unitaria: Etapa Memory ===");
        clk = 1'b0; MemRead = 1'b0; memWrite = 1'b0;
        Branch = 1'b0; zf = 1'b0; alu_res = 32'd12; dr2 = 32'd999;

        // 1. sw en dir_byte = 12 (RAM[3])
        memWrite = 1'b1;
        @(posedge clk); #1;
        memWrite = 1'b0;

        // 2. lw desde dir_byte = 12
        MemRead = 1'b1; #5;
        $display("lw RAM[3] -> read_data=%0d (Esp: 999)", read_data);

        // 3. Logica de salto condicional (Branch & zf)
        Branch = 1'b1; zf = 1'b0; #5;
        $display("Branch=1, ZF=0 -> pc_src_branch=%b (Esp: 0)", pc_src_branch);

        Branch = 1'b1; zf = 1'b1; #5;
        $display("Branch=1, ZF=1 -> pc_src_branch=%b (Esp: 1)", pc_src_branch);
        $stop;
    end
endmodule