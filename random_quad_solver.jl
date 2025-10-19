# Функция для решения квадратного уравнения ax^2 + bx + c = 0 на языке Julia
function solveQuadratic(a, b, c)
    # Проверка на случай, если a = 0 (уравнение не является квадратным)
    if a == 0
        if b == 0
            return c == 0 ? "Уравнение верно для любого x" : "Уравнение не имеет решений"
        else
            # Линейное уравнение: bx + c = 0
            return [-c / b]
        end
    end

    # Вычисляем дискриминант
    discriminant = b^2 - 4*a*c

    # Определяем корни в зависимости от значения дискриминанта
    if discriminant > 0
        # Два различных действительных корня
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return [x1, x2]
    elseif discriminant == 0
        # Один действительный корень (кратный корень)
        x = -b / (2*a)
        return [x]
    else
        # Комплексные корни
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imaginary_part)
        x2 = complex(real_part, -imaginary_part)
        return [x1, x2]
    end
end

# Примеры использования функции
println("Примеры решения квадратных уравнений:")
println("Корни уравнения 2x^2 - 4x + 2 = 0: ", solveQuadratic(2, -4, 2))
println("Корни уравнения x^2 - 5x + 6 = 0: ", solveQuadratic(1, -5, 6))
println("Корни уравнения x^2 + 1 = 0: ", solveQuadratic(1, 0, 1))