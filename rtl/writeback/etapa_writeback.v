// Etapa write-Back == MUX M
module etapa_writeback (
    input  wire        MemtoReg,
    input  wire [31:0] alu_res,
    input  wire [31:0] read_data,
    output wire [31:0] dato_wb
);
    
    mux2 #(.ANCHO(32)) u_mux_memtoreg (
        .sel    (MemtoReg),
        .op0    (alu_res),
        .op1    (read_data),
        .salida (dato_wb)
    );
endmodule