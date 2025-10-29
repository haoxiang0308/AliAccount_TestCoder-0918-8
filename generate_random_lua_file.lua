-- 生成随机命名的Lua文件，包含学生成绩表和平均分计算
local function generate_random_filename()
    local random_part = math.random(100000, 999999)
    local timestamp = os.time()
    return "student_grades_" .. timestamp .. "_" .. random_part .. ".lua"
end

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

-- 创建随机命名的文件
local random_filename = generate_random_filename()
local file = io.open(random_filename, "w")

if file then
    -- 写入Lua代码到文件
    file:write("-- 学生成绩表 (随机生成文件)\n")
    file:write("local student_grades = {\n")
    
    for i, student in ipairs(student_grades) do
        file:write(string.format('    {name = "%s", score = %d}%s\n', 
            student.name, student.score, i == #student_grades and "" or ","))
    end
    
    file:write("}\n\n")
    file:write("-- 计算结果\n")
    file:write(string.format("local total_score = %d\n", total_score))
    file:write(string.format("local student_count = %d\n", student_count))
    file:write(string.format("local average_score = %.2f\n", average_score))
    file:write("\n")
    file:write("-- 打印结果\n")
    file:write('print("学生姓名\\t成绩")\n')
    file:write('print("================")\n')
    
    for i, student in ipairs(student_grades) do
        file:write(string.format('print("%s\\t\\t" .. %d)\n', student.name, student.score))
    end
    
    file:write('print("================")\n')
    file:write(string.format('print("总分: " .. total_score)\n'))
    file:write(string.format('print("学生人数: " .. student_count)\n'))
    file:write(string.format('print("平均分: " .. %.2f)\n', average_score))
    
    file:write("\n-- 返回结果表\n")
    file:write("return {\n")
    file:write("    students = student_grades,\n")
    file:write("    total_score = total_score,\n")
    file:write("    student_count = student_count,\n")
    file:write("    average_score = average_score\n")
    file:write("}\n")
    
    file:close()
    print("已生成随机命名的Lua文件: " .. random_filename)
else
    print("无法创建文件: " .. random_filename)
end