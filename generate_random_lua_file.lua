-- 生成随机命名的Lua文件并保存学生成绩数据

-- 生成随机文件名
local random_chars = {}
for i = 1, 10 do
    local char_code = math.random(97, 122) -- ASCII码 97-122 对应 'a'-'z'
    table.insert(random_chars, string.char(char_code))
end
local random_name = table.concat(random_chars)
local filename = random_name .. ".lua"

-- 学生成绩数据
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

-- 创建包含数据的Lua表
local result_table = {
    grades = student_grades,
    average = average,
    total_students = count
}

-- 将数据写入随机命名的Lua文件
local file = io.open(filename, "w")
if file then
    file:write("-- 学生成绩数据文件\n")
    file:write("local student_data = {\n")
    file:write("    grades = {\n")
    
    for name, grade in pairs(student_grades) do
        file:write(string.format("        [\"%s\"] = %d,\n", name, grade))
    end
    
    file:write("    },\n")
    file:write(string.format("    average = %.2f,\n", average))
    file:write(string.format("    total_students = %d\n", count))
    file:write("}\n\n")
    file:write("return student_data\n")
    
    file:close()
    print("学生成绩数据已保存到文件: " .. filename)
else
    print("无法创建文件: " .. filename)
end