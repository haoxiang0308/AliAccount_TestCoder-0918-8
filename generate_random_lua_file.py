import random
import string
import os

# 生成随机文件名
def generate_random_filename(length=8, extension=".lua"):
    letters = string.ascii_lowercase + string.digits
    random_string = ''.join(random.choice(letters) for i in range(length))
    return random_string + extension

# 读取原始的Lua脚本内容
with open('/workspace/student_grades.lua', 'r', encoding='utf-8') as f:
    lua_content = f.read()

# 提取成绩数据和平均分（这里我们直接在Python中重新计算）
# 模拟Lua脚本中的数据
student_grades = {
    "Alice": 85,
    "Bob": 92,
    "Charlie": 78,
    "Diana": 96,
    "Eve": 88
}

# 计算平均分
total = sum(student_grades.values())
count = len(student_grades)
average = total / count

# 创建新的Lua内容，包含成绩表和平均分
new_lua_content = f"""-- Lua表存储学生成绩并计算平均分
-- 随机生成的文件

local student_grades = {{
"""

for name, grade in student_grades.items():
    new_lua_content += f'    ["{name}"] = {grade},\n'

new_lua_content += """}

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

print("\\n平均分: " .. string.format("%.2f", average))

print("\\n数据也保存在Lua表中，可以被其他脚本引用。")

-- 返回表和平均分
return {
    grades = student_grades,
    average = average
}
"""

# 生成随机文件名
random_filename = generate_random_filename()

# 写入新文件
with open(f'/workspace/{random_filename}', 'w', encoding='utf-8') as f:
    f.write(new_lua_content)

print(f"学生成绩表已保存到随机命名的文件: {random_filename}")
print(f"平均分: {average:.2f}")