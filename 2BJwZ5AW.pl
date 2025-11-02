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
