// Etapa Execute: MUX AluSrc, ALU Control, ALU y calculo de direccion
module etapa_execute (
    input  wire [31:0] pc_mas_4,
    input  wire [31:0] dr1,
    input  wire [31:0] dr2,
    input  wire [31:0] imm_ext,
    input  wire [5:0]  funct,
    input  wire [2:0]  AluOP,
    input  wire        AluSrc,
    output wire [31:0] alu_res,
    output wire        zf,
    output wire [31:0] dir_branch
);
    wire [31:0] operando_b;
    wire [3:0]  alu_ctrl;

    // MUX AluSrc: 0 = DR2 (registro rt), 1 = imm_ext
    mux2 #(.ANCHO(32)) u_mux_alusrc (
        .sel    (AluSrc),
        .op0    (dr2),
        .op1    (imm_ext),
        .salida (operando_b)
    );

    // Control de la ALU
    alu_control u_alu_ctrl (
        .AluOP    (AluOP),
        .funct    (funct),
        .alu_ctrl (alu_ctrl)
    );

    // ALU
    alu u_alu (
        .A         (dr1),
        .B         (operando_b),
        .alu_ctrl  (alu_ctrl),
        .resultado (alu_res),
        .zf        (zf)
    );

    // calculo de direccion 
    assign dir_branch = pc_mas_4 + (imm_ext << 2);
endmodule