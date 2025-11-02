-- Lua表存储学生成绩
local student_grades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "钱七", score = 95}
}

-- 计算平均分
local total = 0
for i, student in ipairs(student_grades) do
    total = total + student.score
end

local average = total / #student_grades

-- 输出结果
print("学生成绩:")
for i, student in ipairs(student_grades) do
    print(student.name .. ": " .. student.score)
end

print("\n平均分: " .. string.format("%.2f", average))

-- 将结果保存到表中
local result = {
    students = student_grades,
    average_score = average
}

return result