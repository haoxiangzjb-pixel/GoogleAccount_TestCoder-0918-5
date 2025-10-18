-- 学生成绩表
local studentGrades = {
    {name = "Alice", score = 85},
    {name = "Bob", score = 92},
    {name = "Charlie", score = 78},
    {name = "Diana", score = 96},
    {name = "Eve", score = 88}
}

-- 计算平均分的函数
function calculateAverage(grades)
    local total = 0
    for i, student in ipairs(grades) do
        total = total + student.score
    end
    return total / #grades
end

-- 输出学生成绩
print("学生成绩:")
for i, student in ipairs(studentGrades) do
    print(student.name .. ": " .. student.score)
end

-- 计算并输出平均分
local average = calculateAverage(studentGrades)
print("\n平均分: " .. average)

-- 返回成绩表和平均分
return {
    grades = studentGrades,
    average = average
}