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

# Check if log file is provided as argument
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path> [error_pattern]\n";
    print "Example: $0 /path/to/logfile.log\n";
    print "Default error pattern: 'ERROR|error|Error|CRITICAL|critical|Critical'\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1] || 'ERROR|error|Error|CRITICAL|critical|Critical';

# Check if log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Open log file for reading
open(my $fh, '<', $log_file) or die "Cannot open '$log_file': $!";

# Count errors
my $error_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    if ($line =~ /($error_pattern)/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

# Generate random filename for output
my $output_filename = generate_random_filename();

# Write results to the randomly named Perl file
open(my $out_fh, '>', $output_filename) or die "Cannot create output file '$output_filename': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Log Analysis Results\n";
print $out_fh "# Generated from log file: $log_file\n";
print $out_fh "# Error pattern searched: $error_pattern\n";
print $out_fh "# Total errors found: $error_count\n\n";

print $out_fh "# Error lines found in the log:\n";
foreach my $error_line (@error_lines) {
    print $out_fh "# " . $error_line . "\n";
}

print $out_fh "\n# Summary data\n";
print $out_fh "my \$total_errors = $error_count;\n";
print $out_fh "my \$source_log = '$log_file';\n";
print $out_fh "my \$search_pattern = '$error_pattern';\n";
print $out_fh "\nprint \"Total errors found: \$total_errors\\n\";\n";
print $out_fh "print \"Source log file: \$source_log\\n\";\n";
print $out_fh "print \"Search pattern: \$search_pattern\\n\";\n";

close($out_fh);

print "Log analysis completed!\n";
print "Found $error_count error(s) in '$log_file'\n";
print "Results saved to '$output_filename'\n";

# Optionally show the first few lines of the generated file
print "\nFirst few lines of generated file:\n";
open(my $preview_fh, '<', $output_filename) or die "Cannot open generated file for preview: $!";
for (my $i = 0; $i < 10; $i++) {
    my $line = <$preview_fh>;
    last unless $line;
    print $line;
}
close($preview_fh);

if (@error_lines > 10) {
    print "... (and " . (@error_lines - 10) . " more error lines)\n";
}