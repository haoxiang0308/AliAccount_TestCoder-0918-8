#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}

# Function to parse log file and count errors
sub parse_log_file {
    my ($log_file) = @_;
    
    # Check if log file exists
    unless (-e $log_file) {
        die "Log file '$log_file' does not exist!\n";
    }
    
    my %error_counts = ();
    
    open(my $fh, '<', $log_file) or die "Cannot open log file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # Look for common error patterns
        if ($line =~ /ERROR|error|Error|CRITICAL|critical|Critical|FATAL|fatal|Fatal/) {
            # Extract the specific error type
            if ($line =~ /(ERROR|error|Error|CRITICAL|critical|Critical|FATAL|fatal|Fatal)[\s:]*([A-Za-z0-9_]+)/i) {
                my $error_type = $2;
                $error_counts{$error_type}++;
            } elsif ($line =~ /(ERROR|error|Error|CRITICAL|critical|Critical|FATAL|fatal|Fatal)/i) {
                my $error_type = $1;
                $error_counts{$error_type}++;
            } else {
                $error_counts{"GenericError"}++;
            }
        }
    }
    
    close($fh);
    
    return %error_counts;
}

# Function to save results to a random-named Perl file
sub save_results {
    my (%error_counts) = @_;
    
    my $output_file = generate_random_filename();
    
    open(my $fh, '>', $output_file) or die "Cannot create output file '$output_file': $!";
    
    print $fh "#!/usr/bin/perl\n";
    print $fh "# Generated log error statistics\n";
    print $fh "# Date: " . localtime() . "\n\n";
    print $fh "use strict;\n";
    print $fh "use warnings;\n\n";
    
    print $fh "# Error statistics from log file\n";
    print $fh "my \%error_stats = (\n";
    
    for my $error_type (sort keys %error_counts) {
        print $fh "    '$error_type' => $error_counts{$error_type},\n";
    }
    
    print $fh ");\n\n";
    print $fh "# Print the statistics\n";
    print $fh "print \"Error Statistics:\\n\";\n";
    print $fh "for my \$error (sort keys \%error_stats) {\n";
    print $fh "    print \"\$error: \$error_stats{\$error}\\n\";\n";
    print $fh "}\n\n";
    print $fh "# Total errors\n";
    print $fh "my \$total_errors = 0;\n";
    print $fh "for my \$count (values \%error_stats) {\n";
    print $fh "    \$total_errors += \$count;\n";
    print $fh "}\n";
    print $fh "print \"\\nTotal Errors: \$total_errors\\n\";\n";
    
    close($fh);
    
    print "Results saved to: $output_file\n";
    
    return $output_file;
}

# Main script
sub main {
    print "Log File Parser and Error Counter\n";
    print "=================================\n\n";
    
    # Get log file from command line or use default
    my $log_file = $ARGV[0] || '/workspace/sample.log';
    
    print "Parsing log file: $log_file\n";
    
    # Parse the log file
    my %error_counts = parse_log_file($log_file);
    
    # Display results
    print "\nError counts found:\n";
    print "-" x 20 . "\n";
    
    if (%error_counts) {
        for my $error_type (sort { $error_counts{$b} <=> $error_counts{$a} } keys %error_counts) {
            printf "%-20s: %d\n", $error_type, $error_counts{$error_type};
        }
        
        my $total = 0;
        $total += $_ for values %error_counts;
        print "-" x 20 . "\n";
        printf "%-20s: %d\n", "TOTAL", $total;
    } else {
        print "No errors found in the log file.\n";
    }
    
    # Save results to a random-named Perl file
    print "\nSaving results to a random-named Perl file...\n";
    my $output_file = save_results(%error_counts);
    
    print "\nSuccessfully created Perl script: $output_file\n";
    print "This script contains the error statistics and can be executed with Perl.\n";
}

# Run main if this script is executed directly
main() if __FILE__ eq $0;