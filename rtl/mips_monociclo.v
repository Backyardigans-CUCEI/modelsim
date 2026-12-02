// Datapath Monociclo MIPS de 32 bits 5 etapas sin registros
module mips_monociclo (
    input  wire        clk,
    input  wire        reset,
    // Salidas de monitoreo para facilitar inspeccion en ondas y testbench
    output wire [31:0] pc_out,
    output wire [31:0] inst_out,
    output wire [31:0] alu_out,
    output wire [31:0] wb_out,
    output wire        zf_out
);
    // Cables de interconexion entre etapas
    wire [31:0] pc_actual, pc_mas_4, instruccion;
    wire [31:0] dr1, dr2, imm_ext;
    wire [5:0]  funct;
    wire        Jump, Branch, MemRead, MemtoReg, memWrite, AluSrc;
    wire [2:0]  AluOP;
    wire [31:0] alu_res, dir_branch;
    wire        zf;
    wire [31:0] read_data;
    wire        pc_src_branch;
    wire [31:0] dato_wb;

    // FETCH
    etapa_fetch u_fetch (
        .clk           (clk),
        .reset         (reset),
        .pc_src_branch (pc_src_branch),
        .jump          (Jump),
        .dir_branch    (dir_branch),
        .pc_actual     (pc_actual),
        .pc_mas_4      (pc_mas_4),
        .instruccion   (instruccion)
    );

    // DECODE
    etapa_decode u_decode (
        .clk         (clk),
        .reset       (reset),
        .instruccion (instruccion),
        .dato_wb     (dato_wb),
        .dr1         (dr1),
        .dr2         (dr2),
        .imm_ext     (imm_ext),
        .funct       (funct),
        .Jump        (Jump),
        .Branch      (Branch),
        .MemRead     (MemRead),
        .MemtoReg    (MemtoReg),
        .AluOP       (AluOP),
        .memWrite    (memWrite),
        .AluSrc      (AluSrc)
    );

    // EXECUTE
    etapa_execute u_execute (
        .pc_mas_4   (pc_mas_4),
        .dr1        (dr1),
        .dr2        (dr2),
        .imm_ext    (imm_ext),
        .funct      (funct),
        .AluOP      (AluOP),
        .AluSrc     (AluSrc),
        .alu_res    (alu_res),
        .zf         (zf),
        .dir_branch (dir_branch)
    );

    // MEMORY
    etapa_memory u_memory (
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

    // WRITE-BACK
    etapa_writeback u_writeback (
        .MemtoReg  (MemtoReg),
        .alu_res   (alu_res),
        .read_data (read_data),
        .dato_wb   (dato_wb)
    );

    // ssalidas de observacion
    assign pc_out   = pc_actual;
    assign inst_out = instruccion;
    assign alu_out  = alu_res;
    assign wb_out   = dato_wb;
    assign zf_out   = zf;
endmodule