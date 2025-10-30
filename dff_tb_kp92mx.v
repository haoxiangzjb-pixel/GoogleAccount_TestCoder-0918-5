// Тестовая плата для D-триггера
`timescale 1ns/1ps

module dff_testbench();
  
  // Объявление сигналов
  reg clk;
  reg rst;
  reg d;
  wire q;
  wire q_bar;
  
  // Инстанс D-триггера (предполагаем, что модуль d_flipflop существует)
  d_flipflop uut (
    .clk(clk),
    .rst(rst),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Генерация тактового сигнала
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Тактовый сигнал с периодом 10
  end
  
  // Тестирование
  initial begin
    // Инициализация
    rst = 1;
    d = 0;
    #10;
    
    // Сброс
    rst = 0;
    #10;
    
    // Тестовые векторы
    d = 1; #10;
    d = 0; #10;
    d = 1; #10;
    d = 1; #10;  // держим 1
    d = 0; #10;
    d = 0; #10;  // держим 0
    
    // Повтор с сбросом
    rst = 1; #10;
    rst = 0; #10;
    
    d = 1; #10;
    d = 0; #10;
    
    // Завершение симуляции
    #20;
    $finish;
  end
  
  // Мониторинг сигналов
  initial begin
    $monitor("Time: %0t | CLK: %b RST: %b D: %b Q: %b Q_BAR: %b", 
             $time, clk, rst, d, q, q_bar);
  end

endmodule