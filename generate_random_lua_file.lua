-- Function to generate a random string for the filename
local function randomString(length)
    local result = {}
    for i = 1, length do
        -- Using ASCII values for letters and numbers
        local charCode = math.random(97, 122) -- lowercase letters a-z
        if math.random(1, 3) == 1 then
            charCode = math.random(65, 90) -- uppercase letters A-Z
        elseif math.random(1, 3) == 2 then
            charCode = math.random(48, 57) -- digits 0-9
        end
        table.insert(result, string.char(charCode))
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
local function calculateAverage(grades)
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
local randomName = randomString(10)
local filename = randomName .. ".lua"

-- Open the file for writing
local file = io.open(filename, "w")

if file then
    -- Write the Lua table and average to the file
    file:write("-- Student grades data\n")
    file:write("local studentGrades = {\n")
    for i, student in ipairs(studentGrades) do
        file:write("    {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n")
    end
    file:write("}\n\n")
    
    file:write("-- Average grade\n")
    file:write("local averageGrade = " .. string.format("%.2f", averageGrade) .. "\n\n")
    
    file:write("-- Print the results\n")
    file:write("print(\"Student Grades:\")\n")
    file:write("for i, student in ipairs(studentGrades) do\n")
    file:write("    print(\"  \" .. student.name .. \": \" .. student.grade)\n")
    file:write("end\n\n")
    
    file:write("print(\"\\nAverage Grade: \" .. averageGrade)\n\n")
    
    file:write("-- Return the data\n")
    file:write("return {\n")
    file:write("    grades = studentGrades,\n")
    file:write("    average = averageGrade\n")
    file:write("}\n")
    
    -- Close the file
    file:close()
    
    print("Data saved to: " .. filename)
    print("Average grade: " .. string.format("%.2f", averageGrade))
else
    print("Error: Could not create file " .. filename)
end