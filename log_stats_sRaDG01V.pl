#!/usr/bin/perl
# Log Analysis Results
# Generated from log file: /workspace/sample.log

use strict;
use warnings;

# Log statistics
my $error_count = 5;
my $warning_count = 1;
my $info_count = 3;
my $total_entries = 9;

# Error details
my @error_lines = (
    "2023-06-01 10:30:16 ERROR Failed to connect to database",
    "2023-06-01 10:30:19 ERROR Connection timeout",
    "2023-06-01 10:30:21 ERROR Invalid user credentials",
    "2023-06-01 10:30:23 ERROR Database query failed",
    "2023-06-01 10:30:24 ERROR File not found",
);

# Print statistics
print "Log Analysis Results:\n";
print "-------------------\n";
print "Total Errors: $error_count\n";
print "Total Warnings: $warning_count\n";
print "Total Info: $info_count\n";
print "Total Entries: $total_entries\n";
print "\nError Details:\n";
foreach my $error (@error_lines) { print "  $error\n"; }
