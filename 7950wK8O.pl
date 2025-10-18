#!/usr/bin/perl
# Log parsing results
# Generated from log file: /workspace/sample.log

my $log_file = '/workspace/sample.log';
my $error_pattern = 'ERROR|error|Error|CRITICAL|FATAL';
my $total_errors = 5;
my @error_lines = (
  "2023-10-01 10:00:10 ERROR Database connection failed",
  "2023-10-01 10:00:20 ERROR Authentication failed",
  "2023-10-01 10:00:30 CRITICAL Server overload",
  "2023-10-01 10:00:40 ERROR Failed to process request",
  "2023-10-01 10:00:50 FATAL System shutdown",
);

# Summary
print "Log file: $log_file\n";
print "Error pattern: $error_pattern\n";
print "Total errors found: $total_errors\n";
print "First few errors:\n";
for my $i (0..(min($#error_lines, 9))) { print "  $error_lines[$i]\n"; }

sub min { return $_[0] < $_[1] ? $_[0] : $_[1]; }
