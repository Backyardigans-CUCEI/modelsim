// Etapa Memory: Memoria de Datos y decision de salto condicional
module etapa_memory (
    input  wire        clk,
    input  wire        MemRead,
    input  wire        memWrite,
    input  wire        Branch,
    input  wire        zf,
    input  wire [31:0] alu_res,
    input  wire [31:0] dr2,
    output wire [31:0] read_data,
    output wire        pc_src_branch
);
    mem_datos u_ram (
        .clk        (clk),
        .MemRead    (MemRead),
        .memWrite   (memWrite),
        .dir_byte   (alu_res),
        .write_data (dr2),
        .read_data  (read_data)
    );

    // Se toma el salto beq solo si Branch == 1 y ZF == 1
    assign pc_src_branch = Branch & zf;
endmodule