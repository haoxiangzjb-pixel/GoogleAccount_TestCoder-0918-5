#!/usr/bin/perl
use strict;
use warnings;

# Regular expression to match email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\b/;

# Sample text containing email addresses
my $text = <<'END_TEXT';
Contact us at support@example.com or sales@company.org.
You can also reach John at john.doe@university.edu
or Mary at mary.smith+newsletter@gmail.com for more information.
For urgent matters, email admin@website.net
END_TEXT

print "Searching for email addresses in the following text:\n";
print "$text\n";
print "Found email addresses:\n";

# Find all email addresses using the regex
my @emails = $text =~ /($email_regex)/g;

foreach my $email (@emails) {
    print "- $email\n";
}

# Example of using the regex to find emails in a file
# Uncomment the following lines to search in a file:
# 
# print "\nSearching in file:\n";
# open my $fh, '<', 'input.txt' or die "Cannot open input.txt: $!";
# while (my $line = <$fh>) {
#     chomp $line;
#     my @line_emails = $line =~ /($email_regex)/g;
#     foreach my $email (@line_emails) {
#         print "- $email\n";
#     }
# }
# close $fh;