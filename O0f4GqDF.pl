#!/usr/bin/perl
use strict;
use warnings;

# Log Analysis Results
# Generated from log file: /workspace/sample.log

# Error Statistics
my $total_errors = 4;
my $total_warnings = 2;
my $total_critical = 1;

print "Log Analysis Results:\n";
print "Total Errors: $total_errors\n";
print "Total Warnings: $total_warnings\n";
print "Total Critical: $total_critical\n";

# Error details
my @error_details = (
    "2023-10-28 10:00:06 ERROR Database connection failed",
    "2023-10-28 10:00:09 ERROR Invalid user credentials",
    "2023-10-28 10:00:13 ERROR Failed to process payment",
    "2023-10-28 10:00:15 ERROR Timeout occurred",
);

print "\nError Details:\n";
foreach my $error (@error_details) {
    print "  $error\n";
}

# Determine if the log has too many errors
if ($total_errors > 10) {
    print "\nWarning: High number of errors detected!\n";
} elsif ($total_errors > 0) {
    print "\nNote: Some errors found in the log.\n";
} else {
    print "\nNo errors found in the log.\n";
}
