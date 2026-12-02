`timescale 1ns/1ps

module tb_alu_control;
    reg  [2:0] AluOP;
    reg  [5:0] funct;
    wire [3:0] alu_ctrl;

    alu_control duv (
        .AluOP    (AluOP),
        .funct    (funct),
        .alu_ctrl (alu_ctrl)
    );

    initial begin
        $display("=== Prueba Unitaria: ALU Control ===");
        funct = 6'b000000;
        AluOP = 3'b000; #10; $display("lw/sw/addi -> alu_ctrl=%b (Esp: 0010)", alu_ctrl);
        AluOP = 3'b001; #10; $display("beq        -> alu_ctrl=%b (Esp: 0110)", alu_ctrl);
        AluOP = 3'b011; #10; $display("slti       -> alu_ctrl=%b (Esp: 0111)", alu_ctrl);
        AluOP = 3'b100; #10; $display("andi       -> alu_ctrl=%b (Esp: 0000)", alu_ctrl);
        AluOP = 3'b101; #10; $display("ori        -> alu_ctrl=%b (Esp: 0001)", alu_ctrl);

        // Tipo R (AluOP = 010)
        AluOP = 3'b010;
        funct = 6'b100000; #10; $display("R: add     -> alu_ctrl=%b (Esp: 0010)", alu_ctrl);
        funct = 6'b100010; #10; $display("R: sub     -> alu_ctrl=%b (Esp: 0110)", alu_ctrl);
        funct = 6'b100100; #10; $display("R: and     -> alu_ctrl=%b (Esp: 0000)", alu_ctrl);
        funct = 6'b100101; #10; $display("R: or      -> alu_ctrl=%b (Esp: 0001)", alu_ctrl);
        funct = 6'b101010; #10; $display("R: slt     -> alu_ctrl=%b (Esp: 0111)", alu_ctrl);
        $stop;
    end
endmodule