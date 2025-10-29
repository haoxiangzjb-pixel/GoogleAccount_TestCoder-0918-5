-- 创建Lua表存储学生成绩
local student_grades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88
}

-- 计算平均分
local total = 0
local count = 0
for name, grade in pairs(student_grades) do
    total = total + grade
    count = count + 1
end

local average = total / count

-- 打印结果
print("学生成绩:")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade)
end

print("\n平均分: " .. average)

-- 将数据保存到表中
local result_table = {
    grades = student_grades,
    average = average,
    total_students = count
}

-- 返回结果表
return result_table