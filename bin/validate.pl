#!/usr/bin/env perl

# Validate EPP XML files against epp.xsd (or another schema).
#
#   bin/validate.pl xml/v5/create_contact.xml xml/v5/update_contact.xml
#   bin/validate.pl --schema dkhm-4.5.xsd some.xml
#   bin/convert-example.pl --to v5 xml/v4/create_host.xml | bin/validate.pl -
#
# Prints "<file> validates" or the validation error for each file, and exits with 1 if one of
# them is not valid. "-" reads from standard input.

use strict;
use warnings;
use FindBin qw($Bin);
use lib "$Bin/../local/lib/perl5";
use Getopt::Long;
use XML::LibXML;

my $schema_file = "$Bin/../epp.xsd";
GetOptions('schema=s' => \$schema_file) && @ARGV
    or die "Usage: $0 [--schema file.xsd] <xml-file|-> ...\n";

my $schema = XML::LibXML::Schema->new(location => $schema_file);
my $failed = 0;
foreach my $file (@ARGV) {
    my $name = $file eq '-' ? 'stdin' : $file;
    my $ok = eval {
        my $doc = $file eq '-' ? XML::LibXML->load_xml(IO => \*STDIN) : XML::LibXML->load_xml(location => $file);
        $schema->validate($doc);
        1;
    };
    if ($ok) { print "$name validates\n" }
    else     { $failed = 1; my $error = "$@"; $error =~ s/\s+\z//; print STDERR "$name fails to validate:\n$error\n" }
}
exit $failed;
