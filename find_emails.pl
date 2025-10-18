#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing email addresses
my $text = "Please contact our team at admin\@testsite.net or info\@testsite.net for assistance.";

# Regular expression to find email addresses
my @emails = $text =~ /[\w\.\-]+@[\w\.\-]+\.[a-zA-Z]{2,}/g;

# Print found email addresses
if (@emails) {
    print "Found emails:\n";
    foreach my $email (@emails) {
        print "$email\n";
    }
} else {
    print "No emails found.\n";
}
