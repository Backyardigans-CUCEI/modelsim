// Fetch + seleccion del siguiente PC
module etapa_fetch (
    input  wire        clk,
    input  wire        reset,
    input  wire        pc_src_branch, 
    input  wire        jump,          
    input  wire [31:0] dir_branch,    
    output wire [31:0] pc_actual,
    output wire [31:0] pc_mas_4,
    output wire [31:0] instruccion
);
    wire [31:0] dir_jump;
    wire [31:0] salida_mux_branch;
    wire [31:0] pc_next;

    // Registro PC
    pc u_pc (
        .clk       (clk),
        .reset     (reset),
        .pc_next   (pc_next),
        .pc_actual (pc_actual)
    );

    // Memoria de instrucciones
    mem_instrucciones u_rom (
        .dir_byte    (pc_actual),
        .instruccion (instruccion)
    );

    // Avance secuencial PC + 4
    assign pc_mas_4 = pc_actual + 32'd4;

    // Direccion de salto incondicional J: {PC+4[31:28], index[25:0], 2'b00}
    assign dir_jump = {pc_mas_4[31:28], instruccion[25:0], 2'b00};

    // MUX 1: Elige entre PC+4 o salto condicional beq
    mux2 #(.ANCHO(32)) u_mux_branch (
        .sel    (pc_src_branch),
        .op0    (pc_mas_4),
        .op1    (dir_branch),
        .salida (salida_mux_branch)
    );

    // MUX 2: Elige entre flujo normal/branch o salto incondicional j
    mux2 #(.ANCHO(32)) u_mux_jump (
        .sel    (jump),
        .op0    (salida_mux_branch),
        .op1    (dir_jump),
        .salida (pc_next)
    );
endmodule