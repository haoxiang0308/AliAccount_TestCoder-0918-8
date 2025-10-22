# 编译和清理目标的Makefile

# 变量定义
CC = gcc
CFLAGS = -Wall -g
SRCDIR = src
OBJDIR = obj
SOURCES = $(wildcard $(SRCDIR)/*.c)
OBJECTS = $(SOURCES:$(SRCDIR)/%.c=$(OBJDIR)/%.o)
TARGET = myprogram

# 默认目标
all: $(TARGET)

# 编译目标
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $@

# 编译源文件为对象文件
$(OBJDIR)/%.o: $(SRCDIR)/%.c
	@mkdir -p $(OBJDIR)
	$(CC) $(CFLAGS) -c $< -o $@

# 清理目标
clean:
	rm -f $(OBJECTS) $(TARGET)
	rmdir $(OBJDIR) 2>/dev/null || true

# 重新编译
rebuild: clean all

# 伪目标声明
.PHONY: all clean rebuild