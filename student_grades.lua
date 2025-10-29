-- 学生成绩表
local student_grades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "钱七", score = 95}
}

-- 计算平均分
local total_score = 0
local student_count = #student_grades

for i, student in ipairs(student_grades) do
    total_score = total_score + student.score
end

local average_score = total_score / student_count

-- 打印结果
print("学生姓名\t成绩")
print("================")
for i, student in ipairs(student_grades) do
    print(student.name .. "\t\t" .. student.score)
end

print("================")
print("总分: " .. total_score)
print("学生人数: " .. student_count)
print("平均分: " .. string.format("%.2f", average_score))

-- 返回包含学生成绩和平均分的表
return {
    students = student_grades,
    total_score = total_score,
    student_count = student_count,
    average_score = average_score
}