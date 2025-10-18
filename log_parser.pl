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

# Check if log file is provided as argument
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path> [error_pattern]\n";
    print "Example: $0 /path/to/logfile.log\n";
    print "Default error pattern: 'ERROR|error|Error|CRITICAL|FATAL'\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1] || 'ERROR|error|Error|CRITICAL|FATAL';

# Check if log file exists
if (!-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Open and read the log file
open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";

my $error_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    if ($line =~ /($error_pattern)/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

# Print summary
print "Log file: $log_file\n";
print "Error pattern: $error_pattern\n";
print "Total errors found: $error_count\n";

# Generate random filename for output
my $output_file = generate_random_filename();

# Write results to the random-named Perl file
open(my $out_fh, '>', $output_file) or die "Could not create output file '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Log parsing results\n";
print $out_fh "# Generated from log file: $log_file\n\n";
print $out_fh "my \$log_file = '$log_file';\n";
print $out_fh "my \$error_pattern = '$error_pattern';\n";
print $out_fh "my \$total_errors = $error_count;\n";
print $out_fh "my \@error_lines = (\n";

foreach my $error_line (@error_lines) {
    # Escape special characters for Perl string
    $error_line =~ s/\\/\\\\/g;
    $error_line =~ s/"/\\"/g;
    print $out_fh "  \"$error_line\",\n";
}

print $out_fh ");\n\n";
print $out_fh "# Summary\n";
print $out_fh "print \"Log file: \$log_file\\n\";\n";
print $out_fh "print \"Error pattern: \$error_pattern\\n\";\n";
print $out_fh "print \"Total errors found: \$total_errors\\n\";\n";
print $out_fh "print \"First few errors:\\n\";\n";
print $out_fh "for my \$i (0..(min(\$#error_lines, 9))) { print \"  \$error_lines[\$i]\\n\"; }\n";
print $out_fh "\nsub min { return \$_[0] < \$_[1] ? \$_[0] : \$_[1]; }\n";

close($out_fh);

print "Results saved to: $output_file\n";

# If user wants to see the content of the generated file
if (@ARGV >= 3 && $ARGV[2] eq '--show') {
    print "\nContent of $output_file:\n";
    print "-" x 40 . "\n";
    open(my $display_fh, '<', $output_file) or die "Could not open generated file for display: $!";
    while (my $line = <$display_fh>) {
        print $line;
    }
    close($display_fh);
    print "-" x 40 . "\n";
}