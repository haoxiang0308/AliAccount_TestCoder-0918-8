#!/bin/bash

# 脚本：检查系统内存使用情况
# 作者：AI助手
# 日期：$(date)

echo "系统内存使用情况报告"
echo "========================"
echo "生成时间: $(date)"
echo

# 使用free命令获取内存信息
echo "内存使用详情:"
free -h
echo

# 显示更详细的内存信息
echo "详细内存信息:"
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"
echo

# 计算内存使用百分比
MEM_INFO=$(free | grep Mem)
TOTAL_MEM=$(echo $MEM_INFO | awk '{print $2}')
USED_MEM=$(echo $MEM_INFO | awk '{print $3}')
MEM_PERCENTAGE=$(echo "scale=2; $USED_MEM * 100 / $TOTAL_MEM" | bc)
echo "内存使用率: $MEM_PERCENTAGE%"

# 显示交换空间信息
echo
echo "交换空间信息:"
free -h | grep Swap

echo
echo "检查完成。"