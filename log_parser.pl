#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}

# Main script logic
sub main {
    print "日志错误统计脚本生成器\n";
    print "请输入要分析的日志文件路径 (或按Enter使用示例日志): ";
    my $log_file = <STDIN>;
    chomp($log_file);
    
    # If no input provided, create a sample log file
    if ($log_file eq '') {
        $log_file = 'sample.log';
        open(my $fh, '>', $log_file) or die "无法创建示例日志文件: $!";
        print $fh "2023-01-01 10:00:01 INFO Application started\n";
        print $fh "2023-01-01 10:00:05 ERROR Database connection failed\n";
        print $fh "2023-01-01 10:00:10 INFO User login\n";
        print $fh "2023-01-01 10:00:15 ERROR Invalid credentials\n";
        print $fh "2023-01-01 10:00:20 ERROR Database connection failed\n";
        print $fh "2023-01-01 10:00:25 WARNING Low memory\n";
        print $fh "2023-01-01 10:00:30 ERROR File not found\n";
        print $fh "2023-01-01 10:00:35 INFO User logout\n";
        close($fh);
        print "已创建示例日志文件: $log_file\n";
    }
    
    # Check if log file exists
    unless (-e $log_file) {
        die "错误: 日志文件 '$log_file' 不存在!\n";
    }
    
    # Count errors in the log file
    my $error_count = 0;
    my @error_lines = ();
    
    open(my $fh, '<', $log_file) or die "无法打开日志文件: $!";
    while (my $line = <$fh>) {
        chomp($line);
        if ($line =~ /ERROR/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    close($fh);
    
    print "日志文件分析完成!\n";
    print "错误总数: $error_count\n";
    
    if ($error_count > 0) {
        print "错误详情:\n";
        foreach my $error_line (@error_lines) {
            print "  $error_line\n";
        }
    }
    
    # Generate the analysis script with random name
    my $random_filename = generate_random_filename();
    print "\n正在生成分析脚本: $random_filename\n";
    
    open(my $output_fh, '>', $random_filename) or die "无法创建输出文件: $!";
    
    print $output_fh <<'EOF';
#!/usr/bin/perl
use strict;
use warnings;

# 日志错误分析脚本
# 此脚本用于分析日志文件中的错误数量

sub analyze_log_errors {
    my ($log_file) = @_;
    
    unless (defined $log_file && -e $log_file) {
        print "错误: 未提供有效的日志文件或文件不存在\n";
        return 0;
    }
    
    my $total_lines = 0;
    my $error_count = 0;
    my $warning_count = 0;
    my @error_lines = ();
    my @warning_lines = ();
    
    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp($line);
        $total_lines++;
        
        if ($line =~ /ERROR/i) {
            $error_count++;
            push @error_lines, $line;
        } elsif ($line =~ /WARNING|WARN/i) {
            $warning_count++;
            push @warning_lines, $line;
        }
    }
    
    close($fh);
    
    print "日志分析结果\n";
    print "=" x 30 . "\n";
    print "总行数: $total_lines\n";
    print "错误数量: $error_count\n";
    print "警告数量: $warning_count\n";
    
    if (@error_lines) {
        print "\n错误详情:\n";
        for my $i (0..$#error_lines) {
            print sprintf("  %d. %s\n", $i+1, $error_lines[$i]);
        }
    }
    
    if (@warning_lines) {
        print "\n警告详情:\n";
        for my $i (0..$#warning_lines) {
            print sprintf("  %d. %s\n", $i+1, $warning_lines[$i]);
        }
    }
    
    return $error_count;
}

# 使用示例
print "使用方法: perl $0 <log_file_path>\n" if @ARGV == 0;

if (@ARGV > 0) {
    my $log_file = $ARGV[0];
    analyze_log_errors($log_file);
} else {
    print "没有提供日志文件路径\n";
}
EOF
    
    close($output_fh);
    
    print "分析脚本已保存到: $random_filename\n";
    print "要运行此脚本，请执行: perl $random_filename <your_log_file>\n";
}

main();