`timescale 1ns/1ps

module PC_tb;
    reg clk = 0;
    reg reset;
    reg [31:0] AddInst;
    wire [31:0] NextInst;

    PC dut (.clk(clk), .reset(reset), .AddInst(AddInst), .NextInst(NextInst));

    always #5 clk = ~clk;

    task comprobar;
        input [31:0] esperado;
        begin
            if (NextInst !== esperado) begin
                $display("FAIL: PC_tb. PC esperado=%0d, observado=%0d", esperado, NextInst);
                $finish;
            end
        end
    endtask

    initial begin
        reset = 1;
        AddInst = 4;
        @(posedge clk);
        #1;
        comprobar(0);

        reset = 0;
        #1;
        comprobar(0); // El PC se conserva hasta el flanco.
        @(posedge clk);
        #1;
        comprobar(4);

        AddInst = 96; // El PC puede recibir un destino de salto.
        @(posedge clk);
        #1;
        comprobar(96);
        $display("PASS: PC_tb");
        $finish;
    end
endmodule
