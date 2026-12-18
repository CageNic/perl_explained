#############################################################################################################################################
# perl print vs say with map - extra lines and poorly formatted, joined at end of printing / file produced in complex data structures part3 #
#############################################################################################################################################

# so to correct...

# 1 hello there5 hi there

# 1 hello there5 hi there
# 9 howdy partner13 good day

# we need to use "\n"
# and produces what looks like a corrected format
# but...
# since 'say' (unlike print), uses a "\n"
# declaring "\n" with 'say' is producing an extra (blank line)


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

######################
# using map directly #
######################

open (my $fh,'>',"out.txt") ;
say $fh map { "$_->{a} @{$_->{b}}\n" } @{$hoaoh->{'first'}} ;
close $fh ;

############
# produces #
############

# 1 hello there
# 5 hi there
# LF (extra line here)


###############################
# using map in a foreach loop #
###############################

open (my $out,'>',"out2.txt") ;
 foreach my $key (keys %{$hoaoh}) {
  say $out map { "$_->{a} @{$_->{b}}\n" } @{$hoaoh->{$key}} ;
}

############
# produces #
############

# 1 hello there
# 5 hi there
# LF (extra line here)
# 9 howdy partner
# 13 good day
# LF (extra line here)

exit ;                         
