module biToBCD (
    input logic[15:0] SW,

    output logic [3:0] digUnidade;
    output logic [3:0] digDezena;
    output logic [3:0] digCentena;
    output logic [3:0] digMilhar;
    output logic [3:0] digDezMilhar;
);

logic [15:0] sobraUnidade;
logic [15:0] sobraDezena;
logic [15:0] sobraCentena;
logic [15:0] sobraMilhar; // sobra desse = dezena de milha

// 1. Dígito das Unidades (0-9999[9])     2¹⁶ = 65536
assign digUnidade        = SW % 10;
assign sobraUnidade      = SW / 10; // (Resultado: 0-6553)

// 2. Dígito das Dezenas (0-999[9])
assign digDezena         = sobraUnidade % 10;
assign sobraDezena       = sobraUnidade / 10; // (Resultado: 0-655)

// 3. Dígito das Centenas (0-99[9])
assign digCentena        = sobraDezena % 10;
assign sobraCentena      = sobraDezena / 10; // (Resultado: 0-65)

// 4. Dígito dos Milhares (0-9[9])
assign digMilhar        = sobraCentena % 10;
assign sobraMilhar      = sobraCentena / 10; // (Resultado: 0-6)

// 5. Dígito das Dezenas de Milhar (0-[9])
assign digDezMilhar     = sobraMilhar; 

endmodule