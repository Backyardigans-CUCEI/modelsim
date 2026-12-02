`timescale 1ns/1ps

module MIPS_Monociclo #(
    parameter ARCHIVO_PROGRAMA = "mem/programa.mem"
) (
    input wire clk,
    input wire reset,
    output wire [31:0] pc,
    output wire [31:0] instruccion
);
    wire [31:0] siguiente_pc;
    wire [31:0] pc_mas_4;
    wire [31:0] pc_branch;
    wire [31:0] pc_despues_branch;
    wire [31:0] pc_jump;

    wire [5:0] opcode, funct;
    wire [4:0] rs, rt, rd, registro_destino;
    wire [31:0] dato_rs, dato_rt;
    wire [31:0] inmediato_ext;
    wire RegDst, Branch, MemRead, MemtoReg, MemWrite, AluSrc, RegWrite, Jump, ExtZero;
    wire [2:0] AluOP, AluControl;
    wire OperacionValida;

    wire [31:0] operando_b;
    wire [31:0] resultado_alu;
    wire ZF, branch_tomado;
    wire [31:0] dato_memoria;
    wire direccion_valida;
    wire [31:0] dato_wb;
    wire escribe_registro;

    // 01 Fetch. El PC guarda una dirección de byte.
    PC contador (.clk(clk), .reset(reset), .AddInst(siguiente_pc), .NextInst(pc));
    MemoriaInstrucciones #(.ARCHIVO(ARCHIVO_PROGRAMA)) imem (
        .direccion(pc), .instruccion(instruccion)
    );
    assign pc_mas_4 = pc + 32'd4;

    // 02 Decode. Extraer los campos y leer el banco.
    assign opcode = instruccion[31:26];
    assign rs = instruccion[25:21];
    assign rt = instruccion[20:16];
    assign rd = instruccion[15:11];
    assign funct = instruccion[5:0];

    UC control (
        .Opcode(opcode), .RegDst(RegDst), .Branch(Branch), .MemRead(MemRead),
        .MemtoReg(MemtoReg), .AluOP(AluOP), .MemWrite(MemWrite), .AluSrc(AluSrc),
        .RegWrite(RegWrite), .Jump(Jump), .ExtZero(ExtZero)
    );
    MUX #(.ANCHO(5)) mux2 (
        .sel(RegDst), .op1(rt), .op2(rd), .salida(registro_destino)
    );
    BancoRegistros banco (
        .clk(clk), .reset(reset), .RegWrite(escribe_registro),
        .AR1(rs), .AR2(rt), .AW(registro_destino), .DW(dato_wb),
        .DR1(dato_rs), .DR2(dato_rt)
    );
    ExtensorInmediato extensor (
        .inmediato(instruccion[15:0]), .ExtZero(ExtZero), .extendido(inmediato_ext)
    );

    // 03 Execute. La segunda entrada de la ALU viene de rt o del inmediato.
    ControlALU control_alu (
        .AluOP(AluOP), .funct(funct), .AluControl(AluControl), .OperacionValida(OperacionValida)
    );
    MUX #(.ANCHO(32)) mux3 (
        .sel(AluSrc), .op1(dato_rt), .op2(inmediato_ext), .salida(operando_b)
    );
    ALU alu (
        .A(dato_rs), .B(operando_b), .AluControl(AluControl),
        .resultado(resultado_alu), .ZF(ZF)
    );

    assign branch_tomado = Branch & ZF;
    assign pc_branch = pc_mas_4 + (inmediato_ext << 2);
    assign pc_jump = {pc_mas_4[31:28], instruccion[25:0], 2'b00};
    MUX #(.ANCHO(32)) mux4 (
        .sel(branch_tomado), .op1(pc_mas_4), .op2(pc_branch), .salida(pc_despues_branch)
    );
    MUX #(.ANCHO(32)) mux5 (
        .sel(Jump), .op1(pc_despues_branch), .op2(pc_jump), .salida(siguiente_pc)
    );

    // 04 Memory. sw guarda el dato de rt; la ALU da la dirección.
    MemoriaDatos dmem (
        .clk(clk), .reset(reset), .MemRead(MemRead), .MemWrite(MemWrite),
        .direccion(resultado_alu), .dato_escritura(dato_rt),
        .dato_lectura(dato_memoria), .direccion_valida(direccion_valida)
    );

    // 05 Write-back. En lw se selecciona la lectura de memoria.
    WriteBack wb (
        .MemtoReg(MemtoReg), .resultado_alu(resultado_alu),
        .dato_memoria(dato_memoria), .dato_wb(dato_wb)
    );
    // La instrucción puede escribir si la operación y el acceso a RAM son válidos.
    assign escribe_registro = RegWrite && OperacionValida
                            && (!MemRead || direccion_valida);
endmodule