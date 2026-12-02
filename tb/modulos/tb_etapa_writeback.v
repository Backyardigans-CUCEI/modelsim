`timescale 1ns/1ps

module tb_etapa_writeback;
    reg         MemtoReg;
    reg  [31:0] alu_res;
    reg  [31:0] read_data;
    wire [31:0] dato_wb;

    etapa_writeback duv (
        .MemtoReg  (MemtoReg),
        .alu_res   (alu_res),
        .read_data (read_data),
        .dato_wb   (dato_wb)
    );

    initial begin
        $display("=== Prueba Unitaria: Etapa Write-Back ===");
        alu_res   = 32'h0000_0019; // Resultado de ALU (25)
        read_data = 32'h0000_0064; // Dato leido de RAM (100)

        MemtoReg = 1'b0; #10;
        $display("MemtoReg=0 (Tipo R/addi) -> dato_wb=%0d (Esp: 25)", dato_wb);

        MemtoReg = 1'b1; #10;
        $display("MemtoReg=1 (lw)          -> dato_wb=%0d (Esp: 100)", dato_wb);
        $stop;
    end
endmodule