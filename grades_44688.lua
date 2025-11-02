-- 学生成绩表和平均分计算
local student_grades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "钱七", score = 95},
}

-- 平均分: 87.60
local average_score = 87.6

-- 打印成绩和平均分
print("学生成绩:")
for i, student in ipairs(student_grades) do
    print(student.name .. ": " .. student.score)
end
print("\n平均分: " .. string.format("%.2f", average_score))

return {students = student_grades, average = average_score}
