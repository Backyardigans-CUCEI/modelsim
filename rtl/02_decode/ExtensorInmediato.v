`timescale 1ns/1ps

module ExtensorInmediato (
    input wire [15:0] inmediato,
    input wire ExtZero,
    output wire [31:0] extendido
);
    assign extendido = ExtZero ? {16'b0, inmediato}
                               : {{16{inmediato[15]}}, inmediato};
endmodule
