#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名
sub generate_random_name {
    my $random_name = "log_stats_" . int(rand(10000)) . "_" . time() . ".pl";
    return $random_name;
}

# 主程序
sub main {
    # 检查参数
    if (@ARGV != 1) {
        print "使用方法: $0 <日志文件路径>\n";
        exit 1;
    }
    
    my $log_file = $ARGV[0];
    
    # 检查日志文件是否存在
    unless (-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在\n";
        exit 1;
    }
    
    # 打开日志文件
    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";
    
    # 统计错误数量
    my %error_count;
    my $total_lines = 0;
    my $error_lines = 0;
    
    while (my $line = <$fh>) {
        chomp $line;
        $total_lines++;
        
        # 查找包含错误关键词的行
        if ($line =~ /(error|ERROR|Error|exception|EXCEPTION|Exception|failed|FAILED|Failed|warning|WARNING|Warning)/i) {
            $error_lines++;
            
            # 提取错误类型并计数
            if ($line =~ /(error|ERROR|Error|exception|EXCEPTION|Exception|failed|FAILED|Failed|warning|WARNING|Warning)/i) {
                my $error_type = $1;
                $error_count{lc($error_type)}++;
            }
        }
    }
    
    close($fh);
    
    # 生成随机文件名
    my $output_file = generate_random_name();
    
    # 写入统计结果到新文件
    open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "# 日志分析统计结果\n";
    print $out_fh "# 源日志文件: $log_file\n";
    print $out_fh "# 分析时间: " . localtime() . "\n\n";
    
    print $out_fh "# 统计摘要\n";
    print $out_fh "my \$total_lines = $total_lines;\n";
    print $out_fh "my \$error_lines = $error_lines;\n";
    print $out_fh "my \$error_rate = " . sprintf("%.2f", ($error_lines / $total_lines) * 100) . ";\n\n";
    
    print $out_fh "# 错误类型统计\n";
    print $out_fh "my \%error_stats = (\n";
    foreach my $error_type (sort keys %error_count) {
        print $out_fh "    '$error_type' => $error_count{$error_type},\n";
    }
    print $out_fh ");\n\n";
    
    print $out_fh "# 打印统计结果\n";
    print $out_fh "print \"日志文件: $log_file\\n\";\n";
    print $out_fh "print \"总行数: \$total_lines\\n\";\n";
    print $out_fh "print \"错误行数: \$error_lines\\n\";\n";
    print $out_fh "print \"错误率: \$error_rate%\\n\";\n";
    print $out_fh "print \"\\n错误类型统计:\\n\";\n";
    print $out_fh "foreach my \$type (sort keys \%error_stats) {\n";
    print $out_fh "    print \"\$type: \$error_stats{\$type}\\n\";\n";
    print $out_fh "}\n";
    
    close($out_fh);
    
    print "统计完成！结果已保存到: $output_file\n";
    print "总行数: $total_lines\n";
    print "错误行数: $error_lines\n";
    print "错误率: " . sprintf("%.2f", ($error_lines / $total_lines) * 100) . "%\n";
    
    print "\n错误类型统计:\n";
    foreach my $error_type (sort keys %error_count) {
        print "$error_type: $error_count{$error_type}\n";
    }
}

main();