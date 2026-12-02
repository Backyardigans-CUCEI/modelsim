`timescale 1ns/1ps

module tb_mux2;
    reg         sel;
    reg  [31:0] op0_32, op1_32;
    wire [31:0] out_32;

    reg  [4:0]  op0_5, op1_5;
    wire [4:0]  out_5;

    // Instancia de 32 bits (datos)
    mux2 #(.ANCHO(32)) duv_32 (
        .sel    (sel),
        .op0    (op0_32),
        .op1    (op1_32),
        .salida (out_32)
    );

    // Instancia de 5 bits (direccion de registro rt/rd)
    mux2 #(.ANCHO(5)) duv_5 (
        .sel    (sel),
        .op0    (op0_5),
        .op1    (op1_5),
        .salida (out_5)
    );

    initial begin
        $display("=== Prueba Unitaria: MUX 2 a 1 (32 y 5 bits) ===");
        op0_32 = 32'h0000_00AA; op1_32 = 32'h0000_00BB;
        op0_5  = 5'd8;           op1_5  = 5'd16;

        sel = 1'b0; #10;
        $display("sel=0 -> out_32=%h (Esp: 000000aa) | out_5=%0d (Esp: 8)", out_32, out_5);

        sel = 1'b1; #10;
        $display("sel=1 -> out_32=%h (Esp: 000000bb) | out_5=%0d (Esp: 16)", out_32, out_5);
        $stop;
    end
endmodule