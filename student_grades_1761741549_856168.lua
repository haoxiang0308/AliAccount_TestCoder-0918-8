-- 学生成绩表 (随机生成文件)
local student_grades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "钱七", score = 95}
}

-- 计算结果
local total_score = 438
local student_count = 5
local average_score = 87.60

-- 打印结果
print("学生姓名\t成绩")
print("================")
print("张三\t\t" .. 85)
print("李四\t\t" .. 92)
print("王五\t\t" .. 78)
print("赵六\t\t" .. 88)
print("钱七\t\t" .. 95)
print("================")
print("总分: " .. total_score)
print("学生人数: " .. student_count)
print("平均分: " .. 87.60)

-- 返回结果表
return {
    students = student_grades,
    total_score = total_score,
    student_count = student_count,
    average_score = average_score
}
