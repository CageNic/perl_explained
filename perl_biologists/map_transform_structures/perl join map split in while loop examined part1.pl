####################################################
# perl join map split in while loop examined part1 #
####################################################

# mapping to a new array is based on whether the elements of the existing array match a regex

# cat testdata3.txt
this is my file containing data
for checking pattern matching with a patter behind the back
only one line contains the p word.

#################
# first example #
#################

# split map join

#####################################################################################
#  using split map join on 3 separate lines                                         #
# note that in the second example where the functions are used together on one line #
# the order is reversed; join map split                                             #
#####################################################################################

# ternary operator is used in both examples

# takes command line arguments of pattern to look for in file
# and name of file

# usage

./perlscript pat filename

#!/usr/bin/perl
use strict;
use warnings;
use feature 'say';

my ($pattern,$file) = @ARGV;
die unless scalar @ARGV == 2;

open (my $fh,'<',$file) or die "Cannot open file $file: $!";
while (my $lines = <$fh>) {
    chomp $lines;
    my @arr = split (/\s/,$lines);                               # split
    my @newarr =  map { $_ =~ m/$pattern/ ? uc($_) : $_ } @arr;  # map
    print join (' ' , @newarr);                                  # join
    print "\n";
}
close $fh;

##################
# second example #
##################

# join map split

#!/usr/bin/perl

use strict;
use warnings;
use feature 'say';

my $str = $ARGV[0];
my $filename = $ARGV[1];
open(my $fh, '<', $filename);     
 
                  # join map split
                           
while (my $line = <$fh>) {      
    my $newline = join(' ', map { $_ =~ m/$str/ ? uc($_) : $_ } split(/ /,$line));
    print $newline;
}
close $fh;
############
# produces #
############
# this is my file containing data
# for checking PATTERN matching with a PATTER behind the back
# only one line contains the p word.
