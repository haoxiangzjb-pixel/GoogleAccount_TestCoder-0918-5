# Функция для решения квадратного уравнения ax^2 + bx + c = 0
function quadratic_roots(a, b, c)
    if a == 0
        if b == 0
            return c == 0 ? [] : "Нет решений"
        else
            return [-c / b]
        end
    end
    
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        sqrt_disc = sqrt(discriminant)
        x1 = (-b + sqrt_disc) / (2*a)
        x2 = (-b - sqrt_disc) / (2*a)
        return [x1, x2]
    elseif discriminant == 0
        x = -b / (2*a)
        return [x]
    else
        real_part = -b / (2*a)
        imag_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imag_part)
        x2 = complex(real_part, -imag_part)
        return [x1, x2]
    end
end

# Примеры использования
println("Решения уравнения x^2 - 5x + 6 = 0: ", quadratic_roots(1, -5, 6))
println("Решения уравнения x^2 - 2x + 1 = 0: ", quadratic_roots(1, -2, 1))
println("Решения уравнения x^2 + 1 = 0: ", quadratic_roots(1, 0, 1))