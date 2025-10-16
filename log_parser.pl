#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [错误模式]\n";
    print "例如: $0 /var/log/app.log\n";
    print "      $0 /var/log/app.log 'ERROR'\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1] || 'error|ERROR|Error|failed|Failed|FAILED|exception|Exception|EXCEPTION';

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";

# 统计错误
my $error_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    if ($line =~ /$error_pattern/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

# 输出结果
print "日志文件: $log_file\n";
print "错误模式: $error_pattern\n";
print "错误总数: $error_count\n";

if (@error_lines > 0) {
    print "\n错误详情:\n";
    for my $i (0 .. $#error_lines) {
        print (($i+1) . ". $error_lines[$i]\n");
    }
}

# 生成随机文件名
my $random_filename = "log_stats_" . int(rand(10000)) . "_" . time() . ".pl";

# 写入结果到随机命名的.pl文件
open(my $out_fh, '>', $random_filename) or die "无法创建输出文件 '$random_filename': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# 日志分析结果\n";
print $out_fh "# 源日志文件: $log_file\n";
print $out_fh "# 错误模式: $error_pattern\n";
print $out_fh "# 分析时间: " . localtime() . "\n";
print $out_fh "\$error_count = $error_count;\n";
print $out_fh "\@error_lines = (\n";
foreach my $error_line (@error_lines) {
    # 转义引号和反斜杠
    $error_line =~ s/\\/\\\\/g;
    $error_line =~ s/"/\\"/g;
    print $out_fh "  \"$error_line\",\n";
}
print $out_fh ");\n";
print $out_fh "\nprint \"错误总数: \$error_count\\n\";\n";
print $out_fh "print \"错误详情:\\n\";\n";
print $out_fh "for my \$i (0 .. \$#error_lines) {\n";
print $out_fh "  print ((\$i+1) . \". \$error_lines[\$i]\\n\");\n";
print $out_fh "}\n";

close($out_fh);

print "\n分析结果已保存到: $random_filename\n";