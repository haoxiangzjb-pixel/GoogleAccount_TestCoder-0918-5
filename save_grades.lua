-- 加载学生成绩脚本
local grades_data = dofile("student_grades.lua")

-- 生成随机文件名
local random_name = "grades_output_" .. math.random(10000, 99999) .. ".lua"

-- 打开文件用于写入
local file = io.open(random_name, "w")

if file then
    -- 写入Lua表数据
    file:write("-- 学生成绩数据及平均分\n")
    file:write("local student_data = {\n")
    
    file:write("  students = {\n")
    for i, student in ipairs(grades_data.students) do
        file:write(string.format("    {name = \"%s\", score = %d},\n", student.name, student.score))
    end
    file:write("  },\n")
    
    file:write(string.format("  average = %.2f\n", grades_data.average))
    file:write("}\n\n")
    
    file:write("-- 访问示例:\n")
    file:write("-- print('平均分: ' .. student_data.average)\n")
    file:write("-- for _, student in ipairs(student_data.students) do\n")
    file:write("--   print(student.name .. ': ' .. student.score)\n")
    file:write("-- end\n\n")
    
    file:write("return student_data\n")
    
    -- 关闭文件
    file:close()
    
    print("学生成绩数据已保存到: " .. random_name)
else
    print("无法创建文件: " .. random_name)
end