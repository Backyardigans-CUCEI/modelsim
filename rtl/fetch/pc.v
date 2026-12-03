// Contador de Programa (PC) - Actualiza en flanco positivo de reloj
module pc (
    input  wire        clk,
    input  wire        reset,
    input  wire [31:0] pc_next,
    output reg  [31:0] pc_actual
);
    always @(posedge clk or posedge reset) begin
        if (reset)
            pc_actual <= 32'd0;
        else
            pc_actual <= pc_next;
    end
endmodule