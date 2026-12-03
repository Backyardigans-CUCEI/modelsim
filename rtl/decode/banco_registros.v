// Banco de 32 registros 
module banco_registros (
    input  wire        clk,
    input  wire        reset,
    input  wire        en_BR,    // RegWrite
    input  wire [4:0]  AR1,      // rs
    input  wire [4:0]  AR2,      // rt
    input  wire [4:0]  AW,       // registro destino (rt o rd)
    input  wire [31:0] DW,       // dato desde Write-Back
    output wire [31:0] DR1,      // dato leido 1
    output wire [31:0] DR2       // dato leido 2
);
    reg [31:0] registros [0:31];
    integer i;

    // Lectura combinacional ($0 siempre es 0)
    assign DR1 = (AR1 == 5'd0) ? 32'd0 : registros[AR1];
    assign DR2 = (AR2 == 5'd0) ? 32'd0 : registros[AR2];

    // Escritura sincrona en flanco positivo
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            for (i = 0; i < 32; i = i + 1)
                registros[i] <= 32'd0;
        end else if (en_BR && (AW != 5'd0)) begin
            registros[AW] <= DW;
        end
    end
endmodule