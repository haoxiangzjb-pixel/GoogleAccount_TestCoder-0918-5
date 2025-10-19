# Функция Julia для решения квадратного уравнения ax^2 + bx + c = 0
function quadratic_solver(a, b, c)
    # Обработка случая, когда a = 0 (уравнение не квадратное)
    if a == 0
        if b == 0
            return c == 0 ? "Уравнение имеет бесконечное число решений" : "Уравнение не имеет решений"
        else
            # Линейное уравнение bx + c = 0
            return [-c / b]
        end
    end

    # Вычисление дискриминанта
    disc = b^2 - 4*a*c

    if disc > 0
        # Два различных действительных корня
        sqrt_disc = sqrt(disc)
        x1 = (-b + sqrt_disc) / (2*a)
        x2 = (-b - sqrt_disc) / (2*a)
        return [x1, x2]
    elseif disc == 0
        # Один действительный корень (кратный корень)
        x = -b / (2*a)
        return [x]
    else
        # Комплексные корни
        real_part = -b / (2*a)
        imag_part = sqrt(-disc) / (2*a)
        x1 = real_part + imag_part*im
        x2 = real_part - imag_part*im
        return [x1, x2]
    end
end

# Демонстрация работы функции
println("Демонстрация решения квадратных уравнений:")
println("Корни уравнения x^2 - 7x + 12 = 0: ", quadratic_solver(1, -7, 12))
println("Корни уравнения x^2 - 4x + 4 = 0: ", quadratic_solver(1, -4, 4))
println("Корни уравнения x^2 + 3x + 5 = 0: ", quadratic_solver(1, 3, 5))