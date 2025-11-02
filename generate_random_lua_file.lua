-- Function to generate a random string
local function randomString(length)
    local result = {}
    for i = 1, length do
        -- Generate a random character (a-z, A-Z, 0-9)
        local charType = math.random(3)
        if charType == 1 then
            -- Lowercase letter
            result[i] = string.char(math.random(97, 122))
        elseif charType == 2 then
            -- Uppercase letter
            result[i] = string.char(math.random(65, 90))
        else
            -- Digit
            result[i] = string.char(math.random(48, 57))
        end
    end
    return table.concat(result)
end

-- Lua table to store student grades
local studentGrades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Function to calculate average grade
function calculateAverage(grades)
    local total = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        total = total + student.grade
        count = count + 1
    end
    
    if count == 0 then
        return 0
    else
        return total / count
    end
end

-- Calculate the average grade
local averageGrade = calculateAverage(studentGrades)

-- Generate a random filename
local randomFileName = "student_data_" .. randomString(8) .. ".lua"

-- Create and write to the random-named file
local file = io.open(randomFileName, "w")
if file then
    file:write("-- Student grades data\n")
    file:write("local studentGrades = {\n")
    
    for i, student in ipairs(studentGrades) do
        file:write("    {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n")
    end
    
    file:write("}\n\n")
    file:write("-- Average grade\n")
    file:write("local averageGrade = " .. string.format("%.2f", averageGrade) .. "\n\n")
    file:write("return {\n")
    file:write("    students = studentGrades,\n")
    file:write("    average = averageGrade\n")
    file:write("}\n")
    
    file:close()
    
    print("Student grades data saved to: " .. randomFileName)
    print("\nStudent Grades:")
    for i, student in ipairs(studentGrades) do
        print("  " .. student.name .. ": " .. student.grade)
    end
    print("\nAverage Grade: " .. string.format("%.2f", averageGrade))
else
    print("Error: Could not create file " .. randomFileName)
end