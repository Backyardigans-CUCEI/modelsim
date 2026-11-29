`timescale 1ns/1ps

module PC (
    input wire clk,
    input wire reset,
    input wire [31:0] AddInst,
    output reg [31:0] NextInst
);
    always @(posedge clk) begin
        if (reset)
            NextInst <= 32'd0;
        else
            NextInst <= AddInst;
    end
endmodule
