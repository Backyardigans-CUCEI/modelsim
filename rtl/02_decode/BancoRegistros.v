`timescale 1ns/1ps

module BancoRegistros (
    input wire clk,
    input wire reset,
    input wire RegWrite,
    input wire [4:0] AR1,
    input wire [4:0] AR2,
    input wire [4:0] AW,
    input wire [31:0] DW,
    output wire [31:0] DR1,
    output wire [31:0] DR2
);
    reg [31:0] registros [0:31];
    integer i;

    assign DR1 = (AR1 == 5'd0) ? 32'b0 : registros[AR1];
    assign DR2 = (AR2 == 5'd0) ? 32'b0 : registros[AR2];

    always @(posedge clk) begin
        if (reset) begin
            for (i = 0; i < 32; i = i + 1)
                registros[i] <= 32'b0;
        end else if (RegWrite && (AW != 5'd0)) begin
            registros[AW] <= DW;
        end
    end
endmodule
