#!/usr/bin/perl
# Log Analysis Results
# Generated from log file: /workspace/sample.log
# Error pattern searched: ERROR|error|Error|CRITICAL|critical|Critical
# Total errors found: 5

# Error lines found in the log:
# 2023-10-01 10:05:23 ERROR Database connection failed
# 2023-10-01 10:07:12 ERROR Invalid credentials provided
# 2023-10-01 10:09:45 ERROR File not found
# 2023-10-01 10:11:20 CRITICAL System failure
# 2023-10-01 10:13:45 ERROR Timeout occurred

# Summary data
my $total_errors = 5;
my $source_log = '/workspace/sample.log';
my $search_pattern = 'ERROR|error|Error|CRITICAL|critical|Critical';

print "Total errors found: $total_errors\n";
print "Source log file: $source_log\n";
print "Search pattern: $search_pattern\n";
