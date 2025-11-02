-- 生成随机命名的Lua文件，包含学生成绩表和平均分计算

-- 生成随机文件名
local random_name = "grades_" .. math.random(10000, 99999) .. ".lua"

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

-- 创建文件内容
local file_content = "-- 学生成绩表和平均分计算\n"
file_content = file_content .. "local student_grades = {\n"
for i, student in ipairs(student_grades) do
    file_content = file_content .. "    {name = \"" .. student.name .. "\", score = " .. student.score .. "},\n"
end
file_content = file_content .. "}\n\n"
file_content = file_content .. "-- 平均分: " .. string.format("%.2f", average) .. "\n"
file_content = file_content .. "local average_score = " .. average .. "\n\n"
file_content = file_content .. "-- 打印成绩和平均分\n"
file_content = file_content .. "print(\"学生成绩:\")\n"
file_content = file_content .. "for i, student in ipairs(student_grades) do\n"
file_content = file_content .. "    print(student.name .. \": \" .. student.score)\n"
file_content = file_content .. "end\n"
file_content = file_content .. "print(\"\\n平均分: \" .. string.format(\"%.2f\", average_score))\n\n"
file_content = file_content .. "return {students = student_grades, average = average_score}\n"

-- 写入文件
local file = io.open(random_name, "w")
if file then
    file:write(file_content)
    file:close()
    print("文件已保存为: " .. random_name)
else
    print("无法创建文件: " .. random_name)
end