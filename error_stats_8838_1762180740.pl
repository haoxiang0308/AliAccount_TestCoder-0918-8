#!/usr/bin/perl
# 错误统计结果
# 从日志文件: sample.log
# 生成时间: Mon Nov  3 14:39:00 2025

# 总错误数: 6
# 错误类型统计:
# CRITICAL: 1
# ERROR: 5

# 错误详情:
# 1: 2023-05-01 10:01:23 ERROR Database connection failed
# 2: 2023-05-01 10:03:42 ERROR File not found exception
# 3: 2023-05-01 10:05:33 ERROR Failed to process request
# 4: 2023-05-01 10:07:15 ERROR Connection timeout
# 5: 2023-05-01 10:09:30 CRITICAL System failure
# 6: 2023-05-01 10:10:12 ERROR Exception in module

# 作为Perl模块的统计变量
our $total_errors = 6;
our %error_types = (
    'CRITICAL' => 1,
    'ERROR' => 5,
);

# 错误行数组
our @error_lines = (
    "2023-05-01 10:01:23 ERROR Database connection failed",
    "2023-05-01 10:03:42 ERROR File not found exception",
    "2023-05-01 10:05:33 ERROR Failed to process request",
    "2023-05-01 10:07:15 ERROR Connection timeout",
    "2023-05-01 10:09:30 CRITICAL System failure",
    "2023-05-01 10:10:12 ERROR Exception in module",
);

1; # 模块返回值
