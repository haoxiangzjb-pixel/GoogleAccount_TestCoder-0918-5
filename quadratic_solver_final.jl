# Функция Julia для решения квадратного уравнения ax^2 + bx + c = 0
function solveQuadraticEquation(a, b, c)
    # Проверяем, является ли уравнение квадратным
    if a == 0
        if b == 0
            return c == 0 ? "Уравнение верно при любом x" : "Уравнение не имеет решений"
        else
            # Линейное уравнение bx + c = 0
            return [-c / b]
        end
    end

    # Вычисляем дискриминант
    discriminant = b^2 - 4*a*c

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

# Примеры использования
println("Примеры решения квадратных уравнений:")
println("x^2 - 6x + 8 = 0: ", solveQuadraticEquation(1, -6, 8))
println("x^2 - 4x + 4 = 0: ", solveQuadraticEquation(1, -4, 4))
println("x^2 + 2x + 5 = 0: ", solveQuadraticEquation(1, 2, 5))