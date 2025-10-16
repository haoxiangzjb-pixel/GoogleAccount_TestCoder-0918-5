#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名的函数
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# 主程序
print "日志文件错误统计脚本\n";
print "此脚本将分析日志文件中的错误次数并输出结果\n\n";

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径>\n";
    print "示例: $0 /path/to/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 检查日志文件是否可读
unless (-r $log_file) {
    print "错误: 无法读取日志文件 '$log_file'\n";
    exit 1;
}

print "正在分析日志文件: $log_file\n";

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";

my $error_count = 0;
my $warning_count = 0;
my $info_count = 0;
my $critical_count = 0;
my @error_lines = ();

# 逐行读取并分析日志
while (my $line = <$fh>) {
    chomp $line;
    
    # 统计不同类型的日志条目
    if ($line =~ /ERROR|error|Error/) {
        $error_count++;
        push @error_lines, $line;
    } elsif ($line =~ /WARNING|warning|Warning/) {
        $warning_count++;
    } elsif ($line =~ /INFO|info|Info/) {
        $info_count++;
    } elsif ($line =~ /CRITICAL|critical|Critical/) {
        $critical_count++;
        push @error_lines, $line;  # 也计入严重错误
    }
}

close($fh);

# 输出统计结果
print "\n日志分析结果:\n";
print "-" x 30 . "\n";
print "错误 (ERROR) 次数: $error_count\n";
print "警告 (WARNING) 次数: $warning_count\n";
print "信息 (INFO) 次数: $info_count\n";
print "严重错误 (CRITICAL) 次数: $critical_count\n";
print "总错误数 (ERROR + CRITICAL): " . ($error_count + $critical_count) . "\n";
print "-" x 30 . "\n";

# 生成随机命名的输出文件
my $output_file = generate_random_filename();

# 创建包含分析结果的脚本
my $timestamp = localtime();
my $output_script = << "EOF";
#!/usr/bin/perl
# 生成于: $timestamp
# 源日志文件: $log_file

use strict;
use warnings;

# 日志分析结果
my \$error_count = $error_count;
my \$warning_count = $warning_count;
my \$info_count = $info_count;
my \$critical_count = $critical_count;
my \$total_errors = \$error_count + \$critical_count;

print "日志分析结果:\\n";
print "-" x 30 . "\\n";
print "错误 (ERROR) 次数: \$error_count\\n";
print "警告 (WARNING) 次数: \$warning_count\\n";
print "信息 (INFO) 次数: \$info_count\\n";
print "严重错误 (CRITICAL) 次数: \$critical_count\\n";
print "总错误数 (ERROR + CRITICAL): \$total_errors\\n";
print "-" x 30 . "\\n";

# 如果需要，可以添加更多功能，例如错误详情列表
# my \@error_lines = (
#   # 在这里可以添加具体的错误行
# );
EOF

# 将结果写入随机命名的文件
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";
print $out_fh $output_script;
close($out_fh);

print "分析结果已保存到: $output_file\n";
print "\n脚本内容预览:\n";
print "=" x 50 . "\n";
print $output_script;
print "=" x 50 . "\n";