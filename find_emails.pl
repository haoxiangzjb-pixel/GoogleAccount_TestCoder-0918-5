#!/usr/bin/perl
use strict;
use warnings;

# Regular expression for matching email addresses
# This regex is a simplified version and may not cover all valid email formats according to RFC standards
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Example text to search for emails
my $text = <<'END_TEXT';
Contact us at support@example.com or sales@company.org.
You can also reach john.doe+newsletter@gmail.com for more information.
Invalid emails like @invalid.com or user@.com will not match.
END_TEXT

# Find all email addresses in the text
my @emails = $text =~ /$email_regex/g;

print "Found email addresses:\n";
foreach my $email (@emails) {
    print " - $email\n";
}