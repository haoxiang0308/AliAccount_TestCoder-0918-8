-- Lua表存储学生成绩并计算平均分

-- 创建一个包含学生成绩的表
local student_grades = {
    {name = "Alice", score = 92},
    {name = "Bob", score = 85},
    {name = "Charlie", score = 78},
    {name = "Diana", score = 96},
    {name = "Eve", score = 88}
}

-- 计算平均分
local total = 0
for i, student in ipairs(student_grades) do
    total = total + student.score
end

local average = total / #student_grades

-- 打印结果
print("学生名单和成绩:")
for i, student in ipairs(student_grades) do
    print(student.name .. ": " .. student.score)
end

print("\n平均分: " .. string.format("%.2f", average))

-- 将结果保存到表中，以便导出
local result = {
    students = student_grades,
    average_score = string.format("%.2f", average)
}

-- 返回结果表
return result