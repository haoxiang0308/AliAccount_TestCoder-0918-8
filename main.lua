-- 生成随机文件名的函数
local function random_string(length)
    local result = {}
    for i = 1, length do
        result[i] = string.char(math.random(97, 122)) -- ASCII码97-122对应a-z
    end
    return table.concat(result)
end

-- 生成随机文件名
local random_filename = "/workspace/" .. random_string(10) .. ".lua"

-- Lua表存储学生成绩
local student_grades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- 计算平均分
local total = 0
for i, student in ipairs(student_grades) do
    total = total + student.grade
end

local average = total / #student_grades

-- 打印结果
print("学生成绩:")
for i, student in ipairs(student_grades) do
    print(student.name .. ": " .. student.grade)
end

print("\n平均分: " .. string.format("%.2f", average))

print("\n保存到文件: " .. random_filename)

-- 将数据保存到随机命名的文件
local file = io.open(random_filename, "w")
if file then
    file:write("-- 学生成绩数据\n")
    file:write("local data = {\n")
    file:write("  students = {\n")
    
    for i, student in ipairs(student_grades) do
        file:write(string.format("    {name = \"%s\", grade = %d},\n", student.name, student.grade))
    end
    
    file:write("  },\n")
    file:write(string.format("  average = %.2f\n", average))
    file:write("}\n\nreturn data\n")
    
    file:close()
    print("数据已成功保存到 " .. random_filename)
else
    print("无法创建文件 " .. random_filename)
end