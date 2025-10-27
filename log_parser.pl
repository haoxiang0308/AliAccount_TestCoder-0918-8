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
        print "Error: Log file '$log_file' does not exist!\n";
        return;
    }
    
    # Count errors
    my $error_count = 0;
    my $warning_count = 0;
    my $critical_count = 0;
    my @error_lines = ();
    
    open(my $fh, '<', $log_file) or die "Cannot open '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # Count different types of errors
        if ($line =~ /error/i) {
            $error_count++;
            push @error_lines, $line;
        }
        if ($line =~ /warning/i) {
            $warning_count++;
        }
        if ($line =~ /critical|fatal/i) {
            $critical_count++;
        }
    }
    
    close($fh);
    
    # Generate random filename for output
    my $output_file = generate_random_filename();
    
    # Write the results to the new Perl script
    open(my $out_fh, '>', $output_file) or die "Cannot create '$output_file': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "use strict;\n";
    print $out_fh "use warnings;\n\n";
    
    print $out_fh "# Log Analysis Results\n";
    print $out_fh "# Generated from log file: $log_file\n\n";
    
    print $out_fh "# Error Statistics\n";
    print $out_fh "my \$total_errors = $error_count;\n";
    print $out_fh "my \$total_warnings = $warning_count;\n";
    print $out_fh "my \$total_critical = $critical_count;\n\n";
    
    print $out_fh "print \"Log Analysis Results:\\n\";\n";
    print $out_fh "print \"Total Errors: \$total_errors\\n\";\n";
    print $out_fh "print \"Total Warnings: \$total_warnings\\n\";\n";
    print $out_fh "print \"Total Critical: \$total_critical\\n\";\n\n";
    
    print $out_fh "# Error details\n";
    print $out_fh "my \@error_details = (\n";
    foreach my $error_line (@error_lines) {
        # Escape quotes and backslashes for Perl string
        $error_line =~ s/\\/\\\\/g;
        $error_line =~ s/"/\\"/g;
        print $out_fh "    \"$error_line\",\n";
    }
    print $out_fh ");\n\n";
    
    print $out_fh "print \"\\nError Details:\\n\";\n";
    print $out_fh "foreach my \$error (\@error_details) {\n";
    print $out_fh "    print \"  \$error\\n\";\n";
    print $out_fh "}\n\n";
    
    print $out_fh "# Determine if the log has too many errors\n";
    print $out_fh "if (\$total_errors > 10) {\n";
    print $out_fh "    print \"\\nWarning: High number of errors detected!\\n\";\n";
    print $out_fh "} elsif (\$total_errors > 0) {\n";
    print $out_fh "    print \"\\nNote: Some errors found in the log.\\n\";\n";
    print $out_fh "} else {\n";
    print $out_fh "    print \"\\nNo errors found in the log.\\n\";\n";
    print $out_fh "}\n";
    
    close($out_fh);
    
    print "Log analysis complete!\n";
    print "Results saved to: $output_file\n";
    print "Total errors found: $error_count\n";
    print "Total warnings found: $warning_count\n";
    print "Total critical errors: $critical_count\n";
}

# Main execution
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path>\n";
    print "Example: $0 /path/to/your/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
parse_log_file($log_file);