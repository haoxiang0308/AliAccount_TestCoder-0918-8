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
        die "Log file $log_file does not exist!\n";
    }
    
    my %error_counts = ();
    my $total_errors = 0;
    
    open(my $fh, '<', $log_file) or die "Could not open $log_file: $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # Look for common error patterns (case insensitive)
        if ($line =~ /error|exception|critical|fatal|warning/i) {
            # Extract the specific error type
            if ($line =~ /(error|exception|critical|fatal|warning)/i) {
                my $error_type = lc($1);
                $error_counts{$error_type}++;
                $total_errors++;
            }
        }
    }
    
    close($fh);
    
    return (\%error_counts, $total_errors);
}

# Main execution
sub main {
    print "Log File Parser\n";
    print "==============\n\n";
    
    # Get log file from command line argument or use default
    my $log_file = $ARGV[0] || '/workspace/sample.log';
    
    print "Parsing log file: $log_file\n";
    
    # Parse the log file
    my ($error_counts_ref, $total_errors) = parse_log_file($log_file);
    my %error_counts = %$error_counts_ref;
    
    # Display results
    print "\nError Statistics:\n";
    print "-----------------\n";
    for my $error_type (sort keys %error_counts) {
        print ucfirst($error_type) . " count: $error_counts{$error_type}\n";
    }
    print "\nTotal errors found: $total_errors\n";
    
    # Generate random filename for output
    my $output_file = generate_random_filename();
    
    # Write the results to the random-named Perl file
    open(my $out_fh, '>', $output_file) or die "Could not create $output_file: $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "use strict;\n";
    print $out_fh "use warnings;\n\n";
    
    print $out_fh "# Log parsing results\n";
    print $out_fh "# Generated from log file: $log_file\n\n";
    
    print $out_fh "# Error counts:\n";
    for my $error_type (sort keys %error_counts) {
        print $out_fh "my \$" . $error_type . "_count = $error_counts{$error_type};\n";
    }
    print $out_fh "my \$total_errors = $total_errors;\n\n";
    
    print $out_fh "# Print results\n";
    print $out_fh "print \"Error Statistics:\\n\";\n";
    print $out_fh "print \"-----------------\\n\";\n";
    for my $error_type (sort keys %error_counts) {
        # Create the output line carefully to avoid variable interpolation issues
        my $line = "print \"" . ucfirst($error_type) . " count: \" . \$" . $error_type . "_count . \"\\n\";\n";
        print $out_fh $line;
    }
    # For total errors, construct the line separately to avoid variable interpolation
    print $out_fh "print \"\\nTotal errors: \" . \$total_errors . \"\\n\";\n";
    
    close($out_fh);
    
    print "\nResults saved to: $output_file\n";
}

# Run the main function
main();