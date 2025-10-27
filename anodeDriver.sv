/*
 * Module: anode_driver
 * * Propósito: Recebe um seletor de 3 bits (digit_select) e ativa 
 * o ânodo correspondente (AN[7:0]) em um display de 
 * ânodo comum (onde 0 = LIGADO, 1 = DESLIGADO).
 */

module anodeDriver (
    input  logic [2:0] digit_select, // O dígito a ser ativado (0-7)
    output logic [7:0] AN            // A saída de 8 bits para os ânodos
);

    // Lógica combinacional para decodificar o seletor
    always_comb begin
        case (digit_select)
            // AN[7:0] -> {AN[7], AN[6], AN[5], AN[4], AN[3], AN[2], AN[1], AN[0]}
            
            3'b000: AN = 8'b11111110; // Acende AN[0] (Dígito 0 - Unidade)
            3'b001: AN = 8'b11111101; // Acende AN[1] (Dígito 1 - Dezena)
            3'b010: AN = 8'b11111011; // Acende AN[2] (Dígito 2 - Centena)
            3'b011: AN = 8'b11110111; // Acende AN[3] (Dígito 3 - Milhar)
            3'b100: AN = 8'b11101111; // Acende AN[4] (Dígito 4 - Dez. de Milhar)
            
            // Para os dígitos 5, 6 e 7 (que não usamos para o número)
            // Mas, por enquanto, vamos seguir a lógica do MUX (que desliga)
            3'b101: AN = 8'b11011111; // Acende AN[5]
            3'b110: AN = 8'b10111111; // Acende AN[6]
            3'b111: AN = 8'b01111111; // Acende AN[7]
            
            // Um 'default' é sempre uma boa prática
            default: AN = 8'b11111111; // Todos desligados
        endcase
    end

endmodule