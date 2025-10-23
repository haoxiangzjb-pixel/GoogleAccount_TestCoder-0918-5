#!/usr/bin/perl
# 日志分析统计结果
# 生成时间: Thu Oct 23 12:31:53 2025

my $log_file = '/workspace/test.log';
my $error_pattern = 'error|ERROR|Error|failed|Failed|FAILED|critical|Critical|CRITICAL';
my $total_errors = 4;
my @error_details = (
    "2023-10-01 10:05:23 ERROR Failed to connect to database",
    "2023-10-01 10:07:12 ERROR Connection timeout",
    "2023-10-01 10:09:45 ERROR Failed to process request",
    "2023-10-01 10:11:20 CRITICAL System failure",
);

# 打印统计结果
print "日志文件: $log_file\n";
print "错误模式: $error_pattern\n";
print "错误总数: $total_errors\n";
print "\n错误详情:\n";
foreach my $err (@error_details) {
    print "$err\n";
}
