`timescale 1ns/1ps

module tb_mips_monociclo;
    reg         clk;
    reg         reset;
    wire [31:0] pc_out;
    wire [31:0] inst_out;
    wire [31:0] alu_out;
    wire [31:0] wb_out;
    wire        zf_out;

    mips_monociclo duv (
        .clk      (clk),
        .reset    (reset),
        .pc_out   (pc_out),
        .inst_out (inst_out),
        .alu_out  (alu_out),
        .wb_out   (wb_out),
        .zf_out   (zf_out)
    );

    // Reloj de periodo 20 ns (flanco positivo cada 20 ns)
    always #10 clk = ~clk;

    initial begin
        clk   = 1'b0;
        reset = 1'b1;
        #15;
        reset = 1'b0; // Libera reset antes del primer flanco en t = 30 ns

        // Ejecutar 19 ciclos completos (suficiente para llegar a PC = 80 y ejecutarlo)
        repeat (19) begin
            @(posedge clk);
            #1; // Pequeno retardo para leer valores estables tras el flanco
            $display("t=%0t | PC=%0d | Inst=%b | ALU_Res=%h | WB=%h | ZF=%b",
                     $time, pc_out, inst_out, alu_out, wb_out, zf_out);
        end

        //  clave y memoria
        #5;
        $display("\n================ VERIFICACION FINAL DE ESTADO ================");
        $display("$zero ($0) = %0d (Esperado: 0)", duv.u_decode.u_banco.registros[0]);
        $display("$t0   ($8) = %0d (Esperado: 10)", duv.u_decode.u_banco.registros[8]);
        $display("$t1   ($9) = %0d (Esperado: -5)", $signed(duv.u_decode.u_banco.registros[9]));
        $display("$t2  ($10) = %0d (Esperado: 5)", duv.u_decode.u_banco.registros[10]);
        $display("$t3  ($11) = %0d (Esperado: 5)", duv.u_decode.u_banco.registros[11]);
        $display("$t4  ($12) = %h (Esperado: 000080f5)", duv.u_decode.u_banco.registros[12]);
        $display("$t5  ($13) = %h (Esperado: 00008005)", duv.u_decode.u_banco.registros[13]);
        $display("$t6  ($14) = %0d (Esperado: 0 - trampas saltadas)", duv.u_decode.u_banco.registros[14]);
        $display("$t7  ($15) = %0d (Esperado: 15)", duv.u_decode.u_banco.registros[15]);
        $display("$s0  ($16) = %0d (Esperado: 15 tras lw)", duv.u_decode.u_banco.registros[16]);
        $display("$s1  ($17) = %0d (Esperado: 25 tras j 20)", duv.u_decode.u_banco.registros[17]);
        $display("$s2  ($18) = %0d (Esperado: 1)", duv.u_decode.u_banco.registros[18]);
        $display("$s3  ($19) = %0d (Esperado: 0)", duv.u_decode.u_banco.registros[19]);
        $display("RAM[1] (dir byte 4) = %0d (Esperado: 15 tras sw)", duv.u_memory.u_ram.ram[1]);
        $stop;
    end
endmodule