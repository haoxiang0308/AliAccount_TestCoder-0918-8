-- Lua表存储学生成绩并计算平均分
-- 随机生成的文件

local student_grades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88,
}

-- 计算平均分
local total = 0
local count = 0
for name, grade in pairs(student_grades) do
    total = total + grade
    count = count + 1
end

local average = total / count

-- 打印结果
print("学生姓名和成绩:")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade)
end

print("\n平均分: " .. string.format("%.2f", average))

print("\n数据也保存在Lua表中，可以被其他脚本引用。")

-- 返回表和平均分
return {
    grades = student_grades,
    average = average
}
