# 编译目标
build:
	@echo "开始编译..."
	# 这里可以添加实际的编译命令，例如：
	# gcc -o myprogram main.c utils.c
	@echo "编译完成"

# 清理目标
clean:
	@echo "开始清理..."
	# 这里可以添加实际的清理命令，例如：
	# rm -f myprogram *.o
	@echo "清理完成"

# 重新编译（先清理再编译）
rebuild: clean build

# 默认目标
.PHONY: build clean rebuild