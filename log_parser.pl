#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [输出文件路径]\n";
    print "如果未指定输出文件路径，则默认为当前目录下的 error_summary.txt\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_file = $ARGV[1] || "error_summary.txt";

# 检查日志文件是否存在
if (!-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

# 初始化计数器
my $total_errors = 0;
my $error_by_type = {};
my $line_number = 0;

# 逐行读取日志文件
while (my $line = <$fh>) {
    $line_number++;
    
    # 查找包含错误关键词的行（不区分大小写）
    if ($line =~ /error|exception|fatal|critical|warning/i) {
        $total_errors++;
        
        # 提取错误类型
        if ($line =~ /(error|exception|fatal|critical|warning)/i) {
            my $error_type = lc($1);
            $error_by_type->{$error_type}++;
        }
    }
}

close($fh);

# 输出结果到控制台
print "日志文件: $log_file\n";
print "总行数: $line_number\n";
print "错误总数: $total_errors\n";
print "按类型统计错误:\n";
foreach my $type (sort keys %$error_by_type) {
    print "  $type: $error_by_type->{$type}\n";
}

# 将结果保存到输出文件
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";
print $out_fh "日志文件: $log_file\n";
print $out_fh "总行数: $line_number\n";
print $out_fh "错误总数: $total_errors\n";
print $out_fh "按类型统计错误:\n";
foreach my $type (sort keys %$error_by_type) {
    print $out_fh "  $type: $error_by_type->{$type}\n";
}
close($out_fh);

print "\n结果已保存到: $output_file\n";