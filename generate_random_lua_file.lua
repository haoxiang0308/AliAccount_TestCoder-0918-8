-- 生成随机命名的Lua文件并保存学生成绩和平均分

math.randomseed(os.time()) -- 设置随机种子

-- 生成随机文件名
local random_name = ""
for i = 1, 10 do
    random_name = random_name .. string.char(math.random(97, 122)) -- 生成随机小写字母
end
random_name = random_name .. ".lua"

-- 学生成绩数据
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

-- 创建文件并写入数据
local file = io.open(random_name, "w")
if file then
    file:write("-- 学生成绩表和平均分\n")
    file:write("local student_data = {\n")
    file:write("    students = {\n")
    
    for i, student in ipairs(student_grades) do
        file:write(string.format("        {name = \"%s\", score = %d},\n", student.name, student.score))
    end
    
    file:write("    },\n")
    file:write(string.format("    average_score = %.2f\n", average))
    file:write("}\n\n")
    file:write("return student_data\n")
    
    file:close()
    print("文件已保存为: " .. random_name)
    print("平均分: " .. string.format("%.2f", average))
else
    print("无法创建文件: " .. random_name)
end