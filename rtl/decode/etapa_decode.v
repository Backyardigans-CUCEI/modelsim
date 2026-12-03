// Etapa Decode (UC, Banco de Registros, MUX destino y Extensor)
module etapa_decode (
    input  wire        clk,
    input  wire        reset,
    input  wire [31:0] instruccion,
    input  wire [31:0] dato_wb,      // Retorno desde Write-Back
    output wire [31:0] dr1,
    output wire [31:0] dr2,
    output wire [31:0] imm_ext,
    output wire [5:0]  funct,
    // Senales de control hacia las demas etapas
    output wire        Jump,
    output wire        Branch,
    output wire        MemRead,
    output wire        MemtoReg,
    output wire [2:0]  AluOP,
    output wire        memWrite,
    output wire        AluSrc
);
    wire       RegDst;
    wire       RegWrite;
    wire       ExtOp;
    wire [4:0] reg_destino;

    assign funct = instruccion[5:0];

    // Unidad de Control
    uc u_uc (
        .Opcode   (instruccion[31:26]),
        .RegDst   (RegDst),
        .Jump     (Jump),
        .Branch   (Branch),
        .MemRead  (MemRead),
        .MemtoReg (MemtoReg),
        .AluOP    (AluOP),
        .memWrite (memWrite),
        .AluSrc   (AluSrc),
        .RegWrite (RegWrite),
        .ExtOp    (ExtOp)
    );

    // MUX destino tipo R
    mux2 #(.ANCHO(5)) u_mux_destino (
        .sel    (RegDst),
        .op0    (instruccion[20:16]),
        .op1    (instruccion[15:11]),
        .salida (reg_destino)
    );

    // Banco de Registros
    banco_registros u_banco (
        .clk   (clk),
        .reset (reset),
        .en_BR (RegWrite),
        .AR1   (instruccion[25:21]),
        .AR2   (instruccion[20:16]),
        .AW    (reg_destino),
        .DW    (dato_wb),
        .DR1   (dr1),
        .DR2   (dr2)
    );

    // Extensor de 16 a 32 bits
    extensor u_extensor (
        .imm16 (instruccion[15:0]),
        .ExtOp (ExtOp),
        .imm32 (imm_ext)
    );
endmodule