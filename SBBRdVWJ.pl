#!/usr/bin/perl
# Generated log error statistics
# Date: Thu Oct 16 06:43:56 2025

use strict;
use warnings;

# Error statistics from log file
my %error_stats = (
    'Data' => 1,
    'Database' => 3,
    'Invalid' => 1,
    'Request' => 1,
    'Server' => 1,
    'System' => 1,
);

# Print the statistics
print "Error Statistics:\n";
for my $error (sort keys %error_stats) {
    print "$error: $error_stats{$error}\n";
}

# Total errors
my $total_errors = 0;
for my $count (values %error_stats) {
    $total_errors += $count;
}
print "\nTotal Errors: $total_errors\n";
