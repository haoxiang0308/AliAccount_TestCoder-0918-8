import random
import string
import os

# 学生成绩数据
student_grades = [
    {"name": "张三", "score": 85},
    {"name": "李四", "score": 92},
    {"name": "王五", "score": 78},
    {"name": "赵六", "score": 88},
    {"name": "钱七", "score": 95}
]

# 计算平均分
total_score = sum(student['score'] for student in student_grades)
student_count = len(student_grades)
average_score = total_score / student_count

# 生成随机文件名
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.lua'
file_path = os.path.join('/workspace', random_filename)

# 创建Lua文件内容
lua_content = f"""-- 学生成绩表
-- 随机生成的文件名: {random_filename}

local student_grades = {{
"""

# 添加学生数据
for student in student_grades:
    lua_content += f'    {{name = "{student["name"]}", score = {student["score"]}}},\n'

lua_content += f"""}}

-- 计算结果
local total_score = {total_score}
local student_count = {student_count}
local average_score = {average_score:.2f}

-- 输出结果
print("学生成绩列表:")
for i, student in ipairs(student_grades) do
    print("  " .. student.name .. ": " .. student.score .. "分")
end

print("\\n总分: " .. total_score)
print("学生人数: " .. student_count)
print("平均分: " .. string.format("%.2f", average_score) .. "分")

-- 返回数据（可用于其他脚本导入）
return {{
    students = student_grades,
    total_score = total_score,
    student_count = student_count,
    average_score = average_score
}}
"""

# 写入文件
with open(file_path, 'w', encoding='utf-8') as f:
    f.write(lua_content)

print(f"Lua文件已创建: {file_path}")
print(f"文件内容:\n{lua_content}")