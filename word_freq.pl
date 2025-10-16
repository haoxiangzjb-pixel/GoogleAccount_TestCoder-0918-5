#!/usr/bin/perl
use strict;
use warnings;

# Check if a filename is provided as argument
if (@ARGV != 1) {
    print "Usage: $0 <filename>\n";
    exit 1;
}

my $filename = $ARGV[0];

# Check if file exists
unless (-e $filename) {
    print "Error: File '$filename' does not exist.\n";
    exit 1;
}

# Open the file for reading
open(my $fh, '<', $filename) or die "Cannot open file '$filename': $!";

# Hash to store word frequencies
my %word_count;

# Read the file line by line
while (my $line = <$fh>) {
    # Convert to lowercase and split into words
    # This regex considers words as sequences of alphanumeric characters and underscores
    my @words = map { s/^\W+|\W+$//gr } split /\s+/;
    for my $word (@words) {
        # Remove leading and trailing punctuation
        $word =~ s/^\W+|\W+$//g;
        # Skip empty strings
        next if $word eq '';
        # Convert to lowercase for case-insensitive counting
        $word = lc($word);
        # Increment the count for this word
        $word_count{$word}++;
    }
}

close($fh);

# Print the word frequencies in descending order of count
for my $word (sort { $word_count{$b} <=> $word_count{$a} } keys %word_count) {
    print "$word: $word_count{$word}\n";
}