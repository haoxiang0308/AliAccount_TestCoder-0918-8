# 编译和清理目标的Makefile示例

CC = gcc
CFLAGS = -Wall -g
TARGET = program
SOURCES = $(wildcard *.c)
OBJECTS = $(SOURCES:.c=.o)

# 默认目标
all: $(TARGET)

# 编译目标
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

# 编译源文件为对象文件
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# 清理编译生成的文件
clean:
	rm -f $(OBJECTS) $(TARGET)

# 清理所有生成的文件（更彻底的清理）
distclean: clean
	rm -f *~ *.bak .DS_Store

# 重新编译
rebuild: distclean all

# 显示帮助信息
help:
	@echo "可用的目标:"
	@echo "  all       - 编译程序 (默认)"
	@echo "  clean     - 清理对象文件和可执行文件"
	@echo "  distclean - 完全清理 (包括备份文件)"
	@echo "  rebuild   - 重新编译整个程序"
	@echo "  help      - 显示此帮助信息"