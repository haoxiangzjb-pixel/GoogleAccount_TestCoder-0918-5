# Julia функция для решения квадратного уравнения ax^2 + bx + c = 0
function quadratic_eqn_solver(a, b, c)
    # Проверяем, является ли уравнение квадратным
    if a == 0
        if b == 0
            return c == 0 ? "Уравнение верно для любого значения x" : "Уравнение не имеет решений"
        else
            # Линейное уравнение bx + c = 0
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

# Примеры использования
println("Примеры решения квадратных уравнений:")
println("x^2 - 9x + 20 = 0: ", quadratic_eqn_solver(1, -9, 20))
println("x^2 - 2x + 1 = 0: ", quadratic_eqn_solver(1, -2, 1))
println("x^2 + 3x + 5 = 0: ", quadratic_eqn_solver(1, 3, 5))