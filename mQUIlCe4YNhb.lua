local function calculateCircleArea(radius)
    if radius < 0 then return 0 end
    local pi = math.pi
    return pi * radius * radius
end

-- Example usage:
-- print(calculateCircleArea(5))
