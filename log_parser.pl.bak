#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return "log_stats_$random_string.pl";
}

# Check if log file is provided as argument
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path> [output_directory]\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_dir = $ARGV[1] || './';

# Check if log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Initialize error counter
my $error_count = 0;
my $warning_count = 0;
my $info_count = 0;
my @error_lines = ();

# Open and read the log file
open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";

while (my $line = <$fh>) {
    chomp $line;
    
    # Count different types of log entries
    if ($line =~ /\bERROR\b/i) {
        $error_count++;
        push @error_lines, $line;
    } elsif ($line =~ /\bWARN\b/i) {
        $warning_count++;
    } elsif ($line =~ /\bINFO\b/i) {
        $info_count++;
    }
}

close($fh);

# Generate random filename for output
my $random_filename = generate_random_filename();
my $output_path = "$output_dir/$random_filename";

# Write the statistics to the random-named Perl file
open(my $out_fh, '>', $output_path) or die "Could not create output file '$output_path': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Log Analysis Results\n";
print $out_fh "# Generated from log file: $log_file\n\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

print $out_fh "# Log statistics\n";
print $out_fh "my \$error_count = $error_count;\n";
print $out_fh "my \$warning_count = $warning_count;\n";
print $out_fh "my \$info_count = $info_count;\n";
print $out_fh "my \$total_entries = " . ($error_count + $warning_count + $info_count) . ";\n\n";

print $out_fh "# Error details\n";
print $out_fh "my \@error_lines = (\n";
foreach my $error_line (@error_lines) {
    print $out_fh "    \"" . escape_string($error_line) . "\",\n";
}
print $out_fh ");\n\n";

print $out_fh "# Print statistics\n";
print $out_fh "print \"Log Analysis Results:\\n\";\n";
print $out_fh "print \"-------------------\\n\";\n";
print $out_fh "print \"Total Errors: \$error_count\\n\";\n";
print $out_fh "print \"Total Warnings: \$warning_count\\n\";\n";
print $out_fh "print \"Total Info: \$info_count\\n\";\n";
print $out_fh "print \"Total Entries: \$total_entries\\n\";\n";
print $out_fh "print \"\\nError Details:\\n\";\n";
print $out_fh "foreach my \$error (\@error_lines) { print \"  \\$error\\n\"; }\n";

close($out_fh);

print "Log analysis completed!\n";
print "Statistics saved to: $output_path\n";
print "Total errors found: $error_count\n";
print "Total warnings found: $warning_count\n";
print "Total info entries found: $info_count\n";

# Helper function to escape special characters in strings
sub escape_string {
    my $str = shift;
    $str =~ s/\\/\\\\/g;  # Escape backslashes
    $str =~ s/"/\\"/g;    # Escape double quotes
    return $str;
}