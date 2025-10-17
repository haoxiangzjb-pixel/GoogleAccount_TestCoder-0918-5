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
    return $random_string . ".pl";
}

# Function to parse log file and count errors
sub parse_log_file {
    my ($log_file) = @_;
    
    # Check if log file exists
    unless (-e $log_file) {
        print "Error: Log file '$log_file' does not exist.\n";
        return;
    }
    
    # Hash to store error counts
    my %error_counts = ();
    
    # Open and read the log file
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # Look for common error patterns in the log line
        if ($line =~ /(ERROR|Error|error|FATAL|Fatal|CRITICAL|Critical)/i) {
            # Extract the specific error type
            if ($line =~ /ERROR|Error|error/i) {
                $error_counts{'ERROR'}++;
            }
            if ($line =~ /FATAL|Fatal/i) {
                $error_counts{'FATAL'}++;
            }
            if ($line =~ /CRITICAL|Critical/i) {
                $error_counts{'CRITICAL'}++;
            }
            
            # Also count the specific error message if available
            if ($line =~ /(?:ERROR|Error|error|FATAL|Fatal|CRITICAL|Critical)[:\s-]+([^\n]+)/i) {
                my $error_msg = $1;
                $error_msg =~ s/^\s+|\s+$//g; # trim whitespace
                $error_counts{$error_msg}++;
            }
        }
    }
    
    close($fh);
    
    return %error_counts;
}

# Function to save results to a random named file
sub save_results {
    my ($results_ref, $original_log) = @_;
    
    my $random_filename = generate_random_filename();
    
    open(my $out_fh, '>', $random_filename) or die "Could not create output file '$random_filename': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "use strict;\n";
    print $out_fh "use warnings;\n\n";
    
    print $out_fh "# Error analysis results for log file: $original_log\n";
    print $out_fh "# Generated on: " . localtime() . "\n\n";
    
    print $out_fh "# Error counts:\n";
    for my $error_type (sort keys %$results_ref) {
        print $out_fh "# $error_type: $results_ref->{$error_type}\n";
    }
    
    print $out_fh "\n# Total errors found: " . sum(values %$results_ref) . "\n";
    
    close($out_fh);
    
    print "Results saved to: $random_filename\n";
    return $random_filename;
}

# Helper function to sum values in a hash
sub sum {
    my @values = @_;
    my $total = 0;
    for my $value (@values) {
        $total += $value;
    }
    return $total;
}

# Main execution
print "Log File Error Counter\n";
print "======================\n";

# Get log file from command line argument or use a default
my $log_file = $ARGV[0] || 'sample.log';

print "Analyzing log file: $log_file\n";

# Parse the log file
my %results = parse_log_file($log_file);

# Display results
print "\nError Analysis Results:\n";
print "-" x 25 . "\n";
for my $error_type (sort keys %results) {
    print sprintf("%-20s: %d\n", $error_type, $results{$error_type});
}

# Save results to a randomly named file
my $output_file = save_results(\%results, $log_file);

print "\nScript saved to: $output_file\n";