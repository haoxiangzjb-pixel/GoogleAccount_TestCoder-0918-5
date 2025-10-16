#!/usr/bin/perl
# 日志分析结果
# 源日志文件: /workspace/test.log
# 错误模式: error|ERROR|Error|failed|Failed|FAILED|exception|Exception|EXCEPTION
# 分析时间: Thu Oct 16 11:39:42 2025
$error_count = 5;
@error_lines = (
  "2023-10-01 10:00:10 ERROR Database connection failed",
  "2023-10-01 10:00:20 ERROR Failed to connect to database",
  "2023-10-01 10:00:30 ERROR Exception in processing module",
  "2023-10-01 10:00:35 DEBUG Error code: 500",
  "2023-10-01 10:00:45 ERROR Failed to process request",
);

print "错误总数: $error_count\n";
print "错误详情:\n";
for my $i (0 .. $#error_lines) {
  print (($i+1) . ". $error_lines[$i]\n");
}
