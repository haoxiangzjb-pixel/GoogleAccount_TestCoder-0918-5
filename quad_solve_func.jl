# Функция Julia для решения квадратного уравнения ax^2 + bx + c = 0
function quad_solve(a, b, c)
    # Проверяем, является ли уравнение квадратным
    if a == 0
        if b == 0
            if c == 0
                return "Уравнение верно для всех x"
            else
                return "Уравнение не имеет решений"
            end
        else
            # Линейное уравнение: bx + c = 0
            return [-c / b]
        end
    end

    # Вычисляем дискриминант
    D = b^2 - 4*a*c

    if D > 0
        # Два различных действительных корня
        sqrt_D = sqrt(D)
        x1 = (-b + sqrt_D) / (2*a)
        x2 = (-b - sqrt_D) / (2*a)
        return [x1, x2]
    elseif D == 0
        # Один действительный корень (кратный корень)
        x = -b / (2*a)
        return [x]
    else
        # Комплексные корни
        real_part = -b / (2*a)
        imag_part = sqrt(-D) / (2*a)
        x1 = complex(real_part, imag_part)
        x2 = complex(real_part, -imag_part)
        return [x1, x2]
    end
end

# Примеры использования функции
println("Примеры решения квадратных уравнений:")
println("x^2 - 5x + 6 = 0 -> ", quad_solve(1, -5, 6))
println("x^2 - 2x + 1 = 0 -> ", quad_solve(1, -2, 1))
println("x^2 + x + 1 = 0 -> ", quad_solve(1, 1, 1))