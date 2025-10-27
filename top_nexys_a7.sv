// device: xc7a100tcsg324-1
module top_nexys_a7 #()(
    input clock,         
    input reset,        

    input  logic[15:0] SW,    // switches
    output logic[15:0] LED,  // leds

    output logic[7:0] DDP, // Pinos dos segmentos
    output logic[7:0] AN   // Pinos dos ânodos (0 = Acende o dígito)
);

    assign LED = SW;

    // --- PEÇA 2: Instanciar o "Calculador"
    logic [3:0] digUnidade;
    logic [3:0] digDezena;
    logic [3:0] digCentena;
    logic [3:0] digMilhar;
    logic [3:0] digDezMilhar;


    biToBCD U1_biToBCD (
        .SW(SW),
        .digUnidade(digUnidade),
        .digDezena(digDezena),
        .digCentena(digCentena),
        .digMilhar(digMilhar),
        .digDezMilhar(digDezMilhar)
    );

    // --- PEÇA 3: Divisor de Clock (O "tick" de 1ms) ---
    
    localparam MAX_COUNT = 99_999; // Conta até 100.000 (para 1ms)
    logic [16:0] contador_divisor;
    logic tick_1ms; // O pulso de 1ms

    // O contador síncrono
    always_ff @(posedge clock or posedge reset) begin
        if (reset) begin
            contador_divisor <= 0;
        end
        else begin
            if (contador_divisor == MAX_COUNT) begin
                contador_divisor <= 0;
            end
            else begin
                contador_divisor <= contador_divisor + 1;
            end
        end
    end

    assign tick_1ms = (contador_divisor == MAX_COUNT);

// --- PEÇA 4a: Seletor de Dígito (muda a cada 1ms) ---
    // Este contador (0-7) decide qual dígito (AN[0] a AN[7]) está ativo.
    logic [2:0] seletor_digito;

    always_ff @(posedge clock or posedge reset) begin
        if (reset) begin
            seletor_digito <= 0;
        end
        else if (tick_1ms) begin // Avança para o próximo dígito a cada "tick"
            seletor_digito <= seletor_digito + 1;
        end
    end

// Este 'fio' vai levar o dígito BCD escolhido para o decoder bcdTo7seg
    logic [3:0] bcd_mux_out; 

    // multiplexador
    always_comb begin
        case (seletor_digito) // 'seletor_digito' é o contador lento (0-7)
            
            // Dígito 0 (mais à direita)
            3'b000: bcd_mux_out = digUnidade;
            
            // Dígito 1
            3'b001: bcd_mux_out = digDezena;
            
            // Dígito 2
            3'b010: bcd_mux_out = digCentena;

            // Dígito 3
            3'b011: bcd_mux_out = digMilhar;
            
            // Dígito 4 (mais à esquerda)
            3'b100: bcd_mux_out = digDezMilhar;
            
            default: bcd_mux_out = 4'b1111; 
        endcase
    end

    // --- PEÇA 5: Instanciar o "Desenhista" (bcdTo7seg) ---
    logic [7:1] segmentos_out; // Fio para a saída dos 7 segmentos

    // "U2" é o nome da instância
    bcdTo7seg U2_bcdTo7seg (
        .bcd_in(bcd_mux_out),
        .segmentos(segmentos_out)
    );
    
    // --- PEÇA 6: Lógica Final de Saída (Ânodos e Segmentos) ---
    assign DDP[7:1] = segmentos_out;
    assign DDP[0] = 1'b1;

    anodeDriver U3_anode_driver (
        .digit_select(seletor_digito),
        .AN(AN)
    );

endmodule