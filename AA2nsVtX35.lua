-- Randomly generated Lua file with student grades
-- Generated on 2025-10-28 15:45:25

-- Student grades table
local student_grades = {
    ["Diana"] = 96,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Eve"] = 88,
    ["Alice"] = 85,
}

-- Function to calculate average grade
function calculate_average(grades)
    local total = 0
    local count = 0
    
    for name, grade in pairs(grades) do
        total = total + grade
        count = count + 1
    end
    
    if count == 0 then
        return 0
    else
        return total / count
    end
end

-- Calculate the average grade
local average_grade = calculate_average(student_grades)

-- Print the results
print("Student Grades:")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade)
end

print("\nAverage Grade: " .. string.format("%.2f", average_grade))

-- Return the table and average for potential use
return {
    grades = student_grades,
    average = average_grade
}
