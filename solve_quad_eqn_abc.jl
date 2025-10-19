# Julia функция для решения квадратного уравнения вида ax^2 + bx + c = 0
function solve_quad_eqn(a, b, c)
    # Обработка случая, когда уравнение не является квадратным
    if a == 0
        if b == 0
            if c == 0
                return "Бесконечное число решений"
            else
                return "Нет решений"
            end
        else
            # Линейное уравнение bx + c = 0
            return [-c / b]
        end
    end
    
    # Вычисление дискриминанта
    D = b^2 - 4*a*c
    
    if D > 0
        # Два различных действительных корня
        x1 = (-b + sqrt(D)) / (2*a)
        x2 = (-b - sqrt(D)) / (2*a)
        return [x1, x2]
    elseif D == 0
        # Один действительный корень (кратный корень)
        x = -b / (2*a)
        return [x]
    else
        # Комплексные корни
        real_part = -b / (2*a)
        imag_part = sqrt(-D) / (2*a)
        root1 = real_part + imag_part*im
        root2 = real_part - imag_part*im
        return [root1, root2]
    end
end

# Примеры использования
println("Примеры решения квадратных уравнений:")
println("Корни уравнения x^2 - 3x + 2 = 0: ", solve_quad_eqn(1, -3, 2))
println("Корни уравнения x^2 - 2x + 1 = 0: ", solve_quad_eqn(1, -2, 1))
println("Корни уравнения x^2 + x + 1 = 0: ", solve_quad_eqn(1, 1, 1))