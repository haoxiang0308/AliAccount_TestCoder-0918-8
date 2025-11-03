#!/usr/bin/perl
use strict;
use warnings;

# Log parsing results
# Generated from log file: /workspace/sample.log

# Error counts:
my $critical_count = 1;
my $error_count = 3;
my $exception_count = 1;
my $fatal_count = 1;
my $warning_count = 1;
my $total_errors = 7;

# Print results
print "Error Statistics:\n";
print "-----------------\n";
print "Critical count: " . $critical_count . "\n";
print "Error count: " . $error_count . "\n";
print "Exception count: " . $exception_count . "\n";
print "Fatal count: " . $fatal_count . "\n";
print "Warning count: " . $warning_count . "\n";
print "\nTotal errors: " . $total_errors . "\n";
