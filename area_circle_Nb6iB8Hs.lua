function area_of_circle(radius)
    if radius < 0 then
        return 0
    end
    return math.pi * radius * radius
end

-- Example usage:
-- print(area_of_circle(5))
