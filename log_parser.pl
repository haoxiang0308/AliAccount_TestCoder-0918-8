#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [错误模式]\n";
    print "示例: $0 /var/log/system.log\n";
    print "示例: $0 /var/log/system.log 'ERROR'\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1] || 'error|ERROR|Error|failed|Failed|FAILED|exception|Exception|EXCEPTION|critical|Critical|CRITICAL';

# 检查日志文件是否存在
if (!-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

# 统计错误
my $error_count = 0;
my @error_lines = ();
my @error_types = ();

while (my $line = <$fh>) {
    chomp $line;
    
    # 检查是否包含错误模式
    if ($line =~ /($error_pattern)/i) {
        $error_count++;
        push @error_lines, $line;
        
        # 提取错误类型
        my ($error_type) = $line =~ /($error_pattern)/i;
        push @error_types, $error_type if $error_type;
    }
}

close($fh);

# 统计不同错误类型的出现次数
my %error_type_count;
foreach my $type (@error_types) {
    $error_type_count{$type}++;
}

# 生成随机命名的.pl文件
my $random_name = "error_stats_" . int(rand(10000)) . "_" . time() . ".pl";

# 保存统计结果到随机命名的.pl文件
open(my $out_fh, '>', $random_name) or die "无法创建输出文件 '$random_name': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# 错误统计结果\n";
print $out_fh "# 从日志文件: $log_file\n";
print $out_fh "# 生成时间: " . localtime() . "\n\n";

print $out_fh "# 总错误数: $error_count\n";
print $out_fh "# 错误类型统计:\n";
foreach my $type (sort keys %error_type_count) {
    print $out_fh "# $type: $error_type_count{$type}\n";
}

print $out_fh "\n# 错误详情:\n";
for my $i (0 .. $#error_lines) {
    print $out_fh "# " . ($i+1) . ": $error_lines[$i]\n";
}

print $out_fh "\n# 作为Perl模块的统计变量\n";
print $out_fh "our \$total_errors = $error_count;\n";
print $out_fh "our \%error_types = (\n";
foreach my $type (sort keys %error_type_count) {
    print $out_fh "    '$type' => $error_type_count{$type},\n";
}
print $out_fh ");\n";

print $out_fh "\n# 错误行数组\n";
print $out_fh "our \@error_lines = (\n";
foreach my $line (@error_lines) {
    # 转义特殊字符
    $line =~ s/\\/\\\\/g;  # 转义反斜杠
    $line =~ s/\"/\\\"/g;  # 转义双引号
    print $out_fh "    \"$line\",\n";
}
print $out_fh ");\n";

print $out_fh "\n1; # 模块返回值\n";

close($out_fh);

print "日志解析完成!\n";
print "总错误数: $error_count\n";
print "错误类型统计:\n";
foreach my $type (sort keys %error_type_count) {
    print "  $type: $error_type_count{$type}\n";
}

print "\n结果已保存到随机命名的Perl文件: $random_name\n";
print "文件内容示例:\n";
print "-------------\n";
open(my $read_fh, '<', $random_name) or die "无法读取输出文件: $!";
my $line_count = 0;
while (my $line = <$read_fh>) {
    print $line;
    $line_count++;
    last if $line_count >= 15;  # 只显示前15行作为示例
}
close($read_fh);

if ($line_count >= 15) {
    print "... (文件还有更多内容)\n";
}