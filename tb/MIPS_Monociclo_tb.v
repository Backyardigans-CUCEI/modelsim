`timescale 1ns/1ps

module MIPS_Monociclo_tb;
    reg clk = 0;
    reg reset;
    wire [31:0] pc, instruccion;
    integer casos = 0;
    integer errores = 0;

    // Usamos 32 para indicar que la instruccion no escribe un registro.
    // Los registros reales van del 0 al 31.
    localparam SIN_ESCRITURA = 32;

    MIPS_Monociclo dut (
        .clk(clk),
        .reset(reset),
        .pc(pc),
        .instruccion(instruccion)
    );

    always #5 clk = ~clk;

    task paso;
        input integer pc_antes, pc_despues, registro;
        input [31:0] valor;
        begin
            casos = casos + 1;

            if (pc !== pc_antes) begin
                $display("ERROR caso %0d: PC inicial esperado=%0d, obtenido=%0d",
                         casos, pc_antes, pc);
                errores = errores + 1;
            end

            // Esperar a que el procesador guarde sus resultados.
            @(posedge clk);
            #1;

            if (pc !== pc_despues) begin
                $display("ERROR caso %0d: PC final esperado=%0d, obtenido=%0d",
                         casos, pc_despues, pc);
                errores = errores + 1;
            end

            if (registro != SIN_ESCRITURA) begin
                if (dut.banco.registros[registro] !== valor) begin
                    $display("ERROR caso %0d: registro $%0d esperado=%h, obtenido=%h",
                             casos, registro, valor, dut.banco.registros[registro]);
                    errores = errores + 1;
                end
            end
        end
    endtask

    initial begin
        reset = 1;
        @(posedge clk);
        #1;
        reset = 0;

        //     PC inicial, PC final, registro, valor esperado
        paso( 0,   4,  1, 32'd7);        // addi
        paso( 4,   8,  2, 32'hfffffffd); // addi con -3
        paso( 8,  12,  3, 32'd4);        // add
        paso(12,  16,  4, 32'hfffffff6); // sub: -10
        paso(16,  20,  5, 32'd1);        // slt verdadero
        paso(20,  24,  6, 32'd0);        // slt falso
        paso(24,  28,  7, 32'hfffffff7); // or
        paso(28,  32,  8, 32'd6);        // and
        paso(32,  36,  9, 32'd1);        // slti verdadero con -5
        paso(36,  40, 10, 32'd0);        // slti falso con -5
        paso(40,  44, 11, 32'h00008000); // andi con inmediato 0x8001
        paso(44,  48, 12, 32'h00008007); // ori con inmediato 0x8000
        paso(48,  52, 13, 32'd20);       // addi: base de memoria

        // sw guarda en la direccion 20 - 4 = 16, que es la palabra 4.
        paso(52, 56, SIN_ESCRITURA, 32'd0);
        if (dut.dmem.memoria[4] !== 32'h00008007) begin
            $display("ERROR en sw: memoria[4]=%h", dut.dmem.memoria[4]);
            errores = errores + 1;
        end

        paso(56, 60, 14, 32'h00008007); // lw recupera el dato
        paso(60, 64,  0, 32'd0);        // addi intenta escribir en $zero
        paso(64, 72, SIN_ESCRITURA, 32'd0); // beq tomado
        paso(72, 76, SIN_ESCRITURA, 32'd0); // beq no tomado
        paso(76, 80, 15, 32'd2);
        paso(80, 84, 15, 32'd1);
        paso(84, 80, SIN_ESCRITURA, 32'd0); // beq hacia atras
        paso(80, 84, 15, 32'd0);
        paso(84, 88, SIN_ESCRITURA, 32'd0); // sale del bucle
        paso(88, 96, SIN_ESCRITURA, 32'd0); // j
        paso(96, 100, 16, 32'd42);

        // Las instrucciones saltadas habrian escrito en $31.
        if (dut.banco.registros[31] !== 32'd0) begin
            $display("ERROR: se ejecuto una instruccion que debia saltarse.");
            errores = errores + 1;
        end

        if (errores == 0)
            $display("PASS: %0d casos, 0 errores.", casos);
        else
            $display("FAIL: %0d casos, %0d errores.", casos, errores);

        $finish;
    end
endmodule