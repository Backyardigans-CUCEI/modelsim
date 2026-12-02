// ROM de 64 palabras deeee 32 bits
module mem_instrucciones (
    input  wire [31:0] dir_byte,
    output wire [31:0] instruccion
);
    reg [31:0] rom [0:63];

    initial begin
        $readmemb("mem/programa.txt", rom);
    end

    // Como PC avanza de 4 en 4 bytes, usamos PC / 4 (bits [7:2]) como indice
    assign instruccion = rom[dir_byte[7:2]];
endmodule