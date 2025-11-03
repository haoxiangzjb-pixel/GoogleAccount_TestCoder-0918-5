// Bancada de testes para um flip-flop D
module ff_testbench;
  
  // Declaração de sinais
  reg clk;
  reg reset;
  reg d;
  wire q, q_bar;
  
  // Instanciação do flip-flop D
  // Supondo que temos um módulo chamado d_flipflop
  d_flipflop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Geração de clock
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Clock com período de 10 unidades de tempo
  end
  
  // Procedimento de teste
  initial begin
    // Inicialização dos sinais
    reset = 1;
    d = 0;
    
    // Espera alguns ciclos com reset ativo
    #15;
    
    // Libera o reset
    reset = 0;
    
    // Teste com diferentes valores de entrada
    #10;
    d = 1;
    #20;
    d = 0;
    #20;
    d = 1;
    #20;
    d = 0;
    
    // Finaliza a simulação
    #10;
    $finish;
  end
  
  // Monitoramento dos sinais
  initial begin
    $monitor("Tempo: %0t | Reset: %b | D: %b | Q: %b | Q_Bar: %b", 
             $time, reset, d, q, q_bar);
  end

endmodule

// Módulo do flip-flop D para teste
module d_flipflop(
  input clk,
  input reset,
  input d,
  output reg q,
  output wire q_bar
);

  assign q_bar = ~q;

  always @(posedge clk or posedge reset) begin
    if (reset)
      q <= 0;
    else
      q <= d;
  end

endmodule