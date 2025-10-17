#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 日志解析和错误统计脚本
sub parse_log_file {
    my ($log_file) = @_;
    
    # 检查日志文件是否存在
    unless (-e $log_file) {
        die "错误: 日志文件 '$log_file' 不存在!\n";
    }
    
    # 打开日志文件
    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    # 遍历每一行
    while (my $line = <$fh>) {
        chomp $line;
        
        # 查找包含错误关键词的行（如ERROR, FATAL, EXCEPTION等）
        if ($line =~ /\b(ERROR|FATAL|CRITICAL|EXCEPTION)\b/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    return ($error_count, \@error_lines);
}

# 生成随机文件名
sub generate_random_filename {
    my $prefix = shift || "script";
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    $random_string .= $chars[rand @chars] for 1..8;
    return "${prefix}_${random_string}.pl";
}

# 主程序
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径>\n";
    print "示例: $0 /path/to/app.log\n";
    exit 1;
}

my $log_file = $ARGV[0];

# 解析日志文件
my ($error_count, $error_lines) = parse_log_file($log_file);

# 输出结果
print "日志文件: $log_file\n";
print "发现错误总数: $error_count\n";
print "\n错误详情:\n";
for my $error_line (@$error_lines) {
    print "$error_line\n";
}

# 生成随机命名的脚本文件
my $random_script_name = generate_random_filename("log_parser");

# 创建新的脚本文件，包含当前脚本的代码
open(my $out_fh, '>', $random_script_name) or die "无法创建文件 '$random_script_name': $!";

print $out_fh <<'EOF';
#!/usr/bin/perl
use strict;
use warnings;

# 日志解析和错误统计脚本
sub parse_log_file {
    my ($log_file) = @_;
    
    # 检查日志文件是否存在
    unless (-e $log_file) {
        die "错误: 日志文件 '$log_file' 不存在!\n";
    }
    
    # 打开日志文件
    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    # 遍历每一行
    while (my $line = <$fh>) {
        chomp $line;
        
        # 查找包含错误关键词的行（如ERROR, FATAL, EXCEPTION等）
        if ($line =~ /\b(ERROR|FATAL|CRITICAL|EXCEPTION)\b/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    return ($error_count, \@error_lines);
}

# 主程序
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径>\n";
    print "示例: $0 /path/to/app.log\n";
    exit 1;
}

my $log_file = $ARGV[0];

# 解析日志文件
my ($error_count, $error_lines) = parse_log_file($log_file);

# 输出结果
print "日志文件: $log_file\n";
print "发现错误总数: $error_count\n";
print "\n错误详情:\n";
for my $error_line (@$error_lines) {
    print "$error_line\n";
}
EOF

close($out_fh);

# 设置新脚本的执行权限
chmod 0755, $random_script_name;

print "\n脚本已保存到随机命名的文件: $random_script_name\n";
print "该脚本可以独立运行来分析日志文件\n";