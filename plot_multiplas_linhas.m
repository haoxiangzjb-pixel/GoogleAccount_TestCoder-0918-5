% Script para plotar gráfico com múltiplas linhas e salvar com nome aleatório
% Execute este script no MATLAB ou Octave

% Gerar dados de exemplo
x = linspace(0, 10, 100);
y1 = sin(x);
y2 = cos(x);
y3 = sin(2*x);
y4 = cos(2*x);

% Criar figura
figure('Position', [100, 100, 800, 600]);

% Plotar múltiplas linhas
plot(x, y1, 'r-', 'LineWidth', 2, 'DisplayName', 'sin(x)');
hold on;
plot(x, y2, 'b--', 'LineWidth', 2, 'DisplayName', 'cos(x)');
plot(x, y3, 'g-.', 'LineWidth', 2, 'DisplayName', 'sin(2x)');
plot(x, y4, 'm:', 'LineWidth', 2, 'DisplayName', 'cos(2x)');
hold off;

% Adicionar legendas, títulos e rótulos
xlabel('X');
ylabel('Y');
title('Gráfico com Múltiplas Linhas');
legend('Location', 'best');
grid on;

% Gerar nome de arquivo aleatório
randomName = sprintf('grafico_%s.png', datestr(now, 'yyyymmdd_HHMMSS'));

% Salvar o gráfico
saveas(gcf, randomName);

% Exibir mensagem de confirmação
fprintf('Gráfico salvo como: %s\n', randomName);
