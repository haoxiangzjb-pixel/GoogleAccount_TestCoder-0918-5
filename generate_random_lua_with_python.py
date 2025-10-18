import random
import string

# Student grades data
student_grades = [
    {"name": "Alice", "grade": 85},
    {"name": "Bob", "grade": 92},
    {"name": "Charlie", "grade": 78},
    {"name": "Diana", "grade": 96},
    {"name": "Eve", "grade": 88}
]

# Calculate average grade
def calculate_average(grades):
    if len(grades) == 0:
        return 0
    total = sum(student["grade"] for student in grades)
    return total / len(grades)

average_grade = calculate_average(student_grades)

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
filename = f"{random_name}.lua"

# Create the Lua file content
lua_content = f"""-- Student grades data
local studentGrades = {{
{chr(10).join([f'    {{name = "{student["name"]}", grade = {student["grade"]}}},' for student in student_grades])}
}}

-- Average grade
local averageGrade = {average_grade:.2f}

-- Print the results
print("Student Grades:")
for i, student in ipairs(studentGrades) do
    print("  " .. student.name .. ": " .. student.grade)
end

print("\\nAverage Grade: " .. averageGrade)

-- Return the data
return {{
    grades = studentGrades,
    average = averageGrade
}}
"""

# Write the content to the file
with open(filename, 'w') as file:
    file.write(lua_content)

print(f"Data saved to: {filename}")
print(f"Average grade: {average_grade:.2f}")