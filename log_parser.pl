#!/usr/bin/perl
use strict;
use warnings;

# Function to parse log file and count errors
sub parse_log_file {
    my ($log_file) = @_;
    my %error_count = ();
    my $total_errors = 0;
    
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        # Look for lines containing ERROR
        if ($line =~ /ERROR/) {
            $total_errors++;
            
            # Extract the specific error message (after "ERROR")
            if ($line =~ /ERROR\s+(.+)/) {
                my $error_msg = $1;
                $error_count{$error_msg}++;
            }
        }
    }
    
    close($fh);
    
    return (\%error_count, $total_errors);
}

# Main script
if (@ARGV != 1) {
    print "Usage: $0 <log_file>\n";
    exit 1;
}

my $log_file = $ARGV[0];
my ($error_count_ref, $total_errors) = parse_log_file($log_file);
my %error_count = %$error_count_ref;

print "Log file: $log_file\n";
print "Total errors found: $total_errors\n";
print "\nDetailed error count:\n";
print "-" x 40 . "\n";

for my $error (sort keys %error_count) {
    print sprintf("%-30s: %d\n", $error, $error_count{$error});
}

# Save results to a file
my $output_file = "error_report_" . int(rand(10000)) . ".txt";
open(my $out_fh, '>', $output_file) or die "Could not create output file '$output_file': $!";

print $out_fh "Log file: $log_file\n";
print $out_fh "Total errors found: $total_errors\n";
print $out_fh "\nDetailed error count:\n";
print $out_fh "-" x 40 . "\n";

for my $error (sort keys %error_count) {
    print $out_fh sprintf("%-30s: %d\n", $error, $error_count{$error});
}

close($out_fh);
print "\nResults saved to: $output_file\n";