import random
import string

# 定义Scala样例类的内容
scala_content = '''// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($$x, $$y)"
}

// 示例坐标点
val point = Point(3.5, 7.2)

// 打印坐标点
println(point)
'''

# 生成随机文件名
random_filename = "point_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".scala"

# 写入文件
with open(random_filename, 'w') as file:
    file.write(scala_content)

print(f"坐标点样例类已保存到文件: {random_filename}")
print("文件内容:")
print(scala_content)