#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [错误模式]\n";
    print "例如: $0 /var/log/system.log\n";
    print "      $0 /var/log/system.log 'ERROR'\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1] || 'error|ERROR|Error|failed|Failed|FAILED|critical|Critical|CRITICAL';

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

# 输出统计结果
print "日志文件: $log_file\n";
print "错误模式: $error_pattern\n";
print "错误总数: $error_count\n";
print "\n错误详情:\n";
foreach my $error_line (@error_lines) {
    print "$error_line\n";
}

# 生成随机文件名
my $random_filename = "log_stats_" . int(rand(10000)) . ".pl";

# 创建包含统计信息的Perl脚本
open(my $out_fh, '>', $random_filename) or die "无法创建输出文件 '$random_filename': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# 日志分析统计结果\n";
print $out_fh "# 生成时间: " . localtime() . "\n\n";
print $out_fh "my \$log_file = '$log_file';\n";
print $out_fh "my \$error_pattern = '$error_pattern';\n";
print $out_fh "my \$total_errors = $error_count;\n";
print $out_fh "my \@error_details = (\n";

foreach my $error_line (@error_lines) {
    # 转义引号和反斜杠
    $error_line =~ s/\\/\\\\/g;
    $error_line =~ s/"/\\"/g;
    print $out_fh "    \"$error_line\",\n";
}

print $out_fh ");\n\n";
print $out_fh "# 打印统计结果\n";
print $out_fh "print \"日志文件: \$log_file\\n\";\n";
print $out_fh "print \"错误模式: \$error_pattern\\n\";\n";
print $out_fh "print \"错误总数: \$total_errors\\n\";\n";
print $out_fh "print \"\\n错误详情:\\n\";\n";
print $out_fh "foreach my \$err (\@error_details) {\n";
print $out_fh "    print \"\$err\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "\n统计结果已保存到: $random_filename\n";
print "该脚本包含详细的错误信息，可直接执行。\n";