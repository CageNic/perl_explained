####################################################
# perl join map split in while loop examined part3 #
####################################################

#######################################################################
# as per part2 - but a replacement in the ternary operator            #
# the replacement string is assigned to a variable with uc            #
# this prints all lines with the pattern 'patt' replaced to uppercase #
#######################################################################

# used with pattern as first argument and file name as second argument

# cat testdata2.txt
# this is my file containing data
# for checking pattern matching with a patt on the back!
# only one line contains the p word.

use strict;
use warnings;
use feature 'say';

my $str = $ARGV[0];
my $filename = $ARGV[1];
my $replace = uc ($str);

open(my $fh, '<', $filename) or die "Cannot open file: $!";

# use r option for substitution and retain original line

while (my $line = <$fh>) {
  chomp $line;
  my $newline =
          join(' ', map { $_ =~ m/$str/ ? $_ =~ s/$str/$replace/rg : $_ } split (/ /,$line));
  say $newline;
}
close $fh;
############
# produces #
############
# this is my file containing data
# for checking PATTern matching with a PATT on the back!
# only one line contains the p word.

####################################################################
# put a next in the script if only want lines matching the pattern #
####################################################################

# while (my $line = <$fh>) {
#  chomp $line;
#  next unless $line =~ m/$str/g;
#  my $newline =
#          join(' ', map { $_ =~ m/$str/ ? $_ =~ s/$str/$replace/rg : $_ } split (/ /,$line));
#  say $newline;
# }
# close $fh;
############
# produces #
############
# for checking PATTern matching with a PATT on the back!

#################################################
# simpler version - doesn't need join map split #
#################################################
# while (my $line = <$fh>) {
#  chomp $line;
#  if ($line =~ m/$str/g) {
  # use r option to retain original
  
#  my $newline = $line =~ s/$str/$replace/gr;
#  say $newline;
#  }
# }
############
# produces #
############
# for checking PATTern matching with a PATT on the back!

########################################################
# don't use if condition if wanting to print all lines #
########################################################

while (my $line = <$fh>) {
  chomp $line;

  # use r option to retain original

  my $newline = $line =~ s/$str/$replace/gr;
  say $newline;
}
close $fh;
############
# produces #
############
# this is my file containing data
# for checking PATTern matching with a PATT on the back!
# only one line contains the p word.

