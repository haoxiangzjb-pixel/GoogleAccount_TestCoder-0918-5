function avg = calculateMean(data)
    % Вычисляет среднее значение элементов в векторе или матрице
    if isempty(data)
        avg = NaN; % Возвращаем NaN, если массив пуст
    else
        avg = mean(data);
    end
end