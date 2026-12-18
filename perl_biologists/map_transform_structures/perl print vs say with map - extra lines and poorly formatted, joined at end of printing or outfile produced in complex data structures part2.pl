#############################################################################################################################################
# perl print vs say with map - extra lines and poorly formatted, joined at end of printing / file produced in complex data structures part2 #
#############################################################################################################################################

# as per part1, but with hash of array incorporated

############################################################
# firstly...thinking you don't have to use "\n" with 'say' #
# ordinarily, you wouldn't                                 #
# but in a complex data structure...                       #
# when not using "\n" - it does as follows                 #
############################################################

#!/usr/bin/perl
use strict ;
use warnings ;
use feature 'say' ;

############################################################
# hash of array of hashes with hash of arrays incorporated #
############################################################

my $hoaoh = {
             'first' => [
                         {
                          a => 1,
                          b => ['hello','there'],
                         },
                         {
                          a => 5,
                          b => ['hi','there'],
                          },
                         ],
             'second' => [
                          {
                           a => 9,
                           b => ['howdy','partner'],
                          },
                         {
                          a => 13,
                          b => ['good','day'],
                          }
                         ]
             } ;

###############################
# either - using map directly #
###############################

# note - you don't ususally decalre "\n" with the say feature
# and you would assume that not declaring it, would not produce an extra line at end of printing / file
# but not declaring it would produce this...

open (my $fh,'>',"out.txt") ;
say $fh map { "$_->{a} @{$_->{b}}" } @{$hoaoh->{'first'}} ;
close $fh ;

############
# produces #
############

# 1 hello there5 hi there

####################################
# or - using map in a foreach loop #
####################################

open (my $out,'>',"out2.txt") ;
 foreach my $key (keys %{$hoaoh}) {
  say $out map { "$_->{a} @{$_->{b}}" } @{$hoaoh->{$key}} ;
}

############
# produces #
############

# 1 hello there5 hi there
# 9 howdy partner13 good day



############################################################
# but - everything printed in loops is correctly formatted #
# no "\n" used                                             #
# no extra blank line produced                             #
# no poorly formatted, joined lines                        #
############################################################

# note - not using a slice here, as did in part1, because 'b' in @slice = ('a','b')
# is a hash of arrays, and 'a' is a hash
# so can't mix the two structures in a slice

open (my $outfh,'>',"out3.txt") ;
foreach my $key (keys %{$hoaoh}) {
 foreach my $array_key ( @{$hoaoh->{$key}} ) {
   say $outfh "$key\t$array_key->{a} @{$array_key->{b}}" ;
 }
}

############
# produces #
############
# first	1 hello there
# first	5 hi there
# second	9 howdy partner
# second	13 good day

exit ;                         
