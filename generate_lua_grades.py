import random
import os

# Create a Lua table to store student grades
student_grades = {
    "Alice": 85,
    "Bob": 92,
    "Charlie": 78,
    "Diana": 96,
    "Eve": 88
}

# Calculate average grade
def calculate_average(grades):
    if len(grades) == 0:
        return 0
    return sum(grades.values()) / len(grades)

average = calculate_average(student_grades)

# Print the grades and average
print("Student Grades:")
for name, grade in student_grades.items():
    print(f"{name}: {grade}")

print(f"\nAverage Grade: {average:.2f}")

# Generate a random suffix for the filename
random_suffix = random.randint(10000, 99999)
filename = f"student_grades_{random_suffix}.lua"

# Write the Lua code to the file
with open(filename, 'w') as file:
    file.write("-- Student grades data\n")
    file.write("local studentGrades = {\n")
    for name, grade in student_grades.items():
        file.write(f"    [\"{name}\"] = {grade},\n")
    file.write("}\n\n")
    file.write("-- Average grade\n")
    file.write(f"local average = {average}\n\n")
    file.write("return {grades = studentGrades, average = average}\n")

print(f"\nData saved to: {filename}")