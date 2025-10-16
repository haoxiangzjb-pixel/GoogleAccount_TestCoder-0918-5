#!/usr/bin/perl
# 生成于: Thu Oct 16 15:04:35 2025
# 源日志文件: /workspace/test.log

use strict;
use warnings;

# 日志分析结果
my $error_count = 3;
my $warning_count = 2;
my $info_count = 3;
my $critical_count = 2;
my $total_errors = $error_count + $critical_count;

print "日志分析结果:\n";
print "-" x 30 . "\n";
print "错误 (ERROR) 次数: $error_count\n";
print "警告 (WARNING) 次数: $warning_count\n";
print "信息 (INFO) 次数: $info_count\n";
print "严重错误 (CRITICAL) 次数: $critical_count\n";
print "总错误数 (ERROR + CRITICAL): $total_errors\n";
print "-" x 30 . "\n";

# 如果需要，可以添加更多功能，例如错误详情列表
# my @error_lines = (
#   # 在这里可以添加具体的错误行
# );
