import random
import string

# 生成随机文件名
random_number = random.randint(10000, 99999)
random_filename = f"grades_{random_number}.lua"

# 学生成绩数据
student_grades = [
    {"name": "张三", "score": 85},
    {"name": "李四", "score": 92},
    {"name": "王五", "score": 78},
    {"name": "赵六", "score": 88},
    {"name": "钱七", "score": 95}
]

# 计算平均分
total = sum(student["score"] for student in student_grades)
average = total / len(student_grades)

# 创建Lua文件内容
lua_content = f"""-- 学生成绩表和平均分计算
local student_grades = {{
"""

for student in student_grades:
    lua_content += f'    {{name = "{student["name"]}", score = {student["score"]}}},\n'

lua_content += f"""}}\n
-- 平均分: {average:.2f}
local average_score = {average}

-- 打印成绩和平均分
print("学生成绩:")
for i, student in ipairs(student_grades) do
    print(student.name .. ": " .. student.score)
end
print("\\n平均分: " .. string.format("%.2f", average_score))

return {{students = student_grades, average = average_score}}
"""

# 写入文件
with open(random_filename, 'w', encoding='utf-8') as file:
    file.write(lua_content)

print(f"文件已保存为: {random_filename}")