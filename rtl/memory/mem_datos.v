// Memoria de Datos RAm de 64 palabras de 32 bits
module mem_datos (
    input  wire        clk,
    input  wire        MemRead,
    input  wire        memWrite,
    input  wire [31:0] dir_byte,
    input  wire [31:0] write_data,
    output wire [31:0] read_data
);
    reg [31:0] ram [0:63];

    initial begin
        $readmemb("mem/datos_init.txt", ram);
    end

    //lectura (dir_byte / 4)
    assign read_data = MemRead ? ram[dir_byte[7:2]] : 32'd0;

    // escritura sincrona en flanco +
    always @(posedge clk) begin
        if (memWrite)
            ram[dir_byte[7:2]] <= write_data;
    end
endmodule