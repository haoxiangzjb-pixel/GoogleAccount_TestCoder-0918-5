#!/usr/bin/perl
use strict;
use warnings;

# Word Frequency Counter
# Usage: perl script_name.pl <filename>

# Check if filename argument is provided
if (@ARGV != 1) {
    die "Usage: $0 <filename>\n";
}

my $filename = $ARGV[0];

# Check if file exists
unless (-e $filename) {
    die "Error: File '$filename' not found.\n";
}

# Open the file for reading
open(my $fh, '<', $filename) or die "Error: Cannot open file '$filename': $!\n";

# Hash to store word frequencies
my %word_count;

# Read file line by line
while (my $line = <$fh>) {
    # Convert to lowercase and extract words (alphanumeric sequences)
    my @words = ($line =~ /\b[a-zA-Z]+\b/g);
    
    # Count each word
    foreach my $word (@words) {
        $word = lc($word);  # Convert to lowercase for case-insensitive counting
        $word_count{$word}++;
    }
}

close($fh);

# Print results sorted by frequency (descending)
print "\nWord Frequency Report:\n";
print "=" x 30 . "\n";

foreach my $word (sort { $word_count{$b} <=> $word_count{$a} } keys %word_count) {
    printf "%-20s %d\n", $word, $word_count{$word};
}

print "=" x 30 . "\n";
print "Total unique words: " . scalar(keys %word_count) . "\n";
