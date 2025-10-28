#!/usr/bin/perl
# 日志分析统计结果
# 源日志文件: another_sample.log
# 分析时间: Tue Oct 28 13:01:37 2025

# 统计摘要
my $total_lines = 9;
my $error_lines = 5;
my $error_rate = 55.56;

# 错误类型统计
my %error_stats = (
    'error' => 3,
    'exception' => 1,
    'warning' => 1,
);

# 打印统计结果
print "日志文件: another_sample.log\n";
print "总行数: $total_lines\n";
print "错误行数: $error_lines\n";
print "错误率: $error_rate%\n";
print "\n错误类型统计:\n";
foreach my $type (sort keys %error_stats) {
    print "$type: $error_stats{$type}\n";
}
