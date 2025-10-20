-- Функция для вычисления площади круга
function calculateCircleArea(radius)
    return math.pi * radius * radius
end

-- Пример использования функции
local radius = 5
local area = calculateCircleArea(radius)
print("Площадь круга с радиусом " .. radius .. " равна " .. area)