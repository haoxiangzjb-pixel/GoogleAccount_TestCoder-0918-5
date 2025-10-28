#!/usr/bin/perl
use strict;
use warnings;

# Regular expression to match email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Sample text with email addresses
my $text = 'Contact us at support@example.com or sales@company.org for more information. 
            You can also reach John at john.doe@gmail.com or admin@website.net.';

print "Searching for email addresses in the text...\n\n";
print "Text: $text\n\n";

# Find all email addresses using the regex
my @emails = $text =~ /($email_regex)/g;

print "Found email addresses:\n";
foreach my $email (@emails) {
    print "- $email\n";
}

# Example of reading from a file or user input
print "\n" . "="x50 . "\n";
print "Enter text to search for emails (press Ctrl+D when done):\n";
my $input_text = do { local $/; <STDIN> };

if (defined $input_text) {
    my @input_emails = $input_text =~ /($email_regex)/g;
    if (@input_emails) {
        print "\nEmails found in your input:\n";
        foreach my $email (@input_emails) {
            print "- $email\n";
        }
    } else {
        print "\nNo email addresses found in your input.\n";
    }
}
