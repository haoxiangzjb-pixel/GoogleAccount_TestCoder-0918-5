-- 学生成绩数据及平均分
local student_data = {
  students = {
    {name = "Alice", score = 85},
    {name = "Bob", score = 92},
    {name = "Charlie", score = 78},
    {name = "Diana", score = 96},
    {name = "Eve", score = 88},
  },
  average = 87.80
}

-- 访问示例:
-- print('平均分: ' .. student_data.average)
-- for _, student in ipairs(student_data.students) do
--   print(student.name .. ': ' .. student.score)
-- end

return student_data
