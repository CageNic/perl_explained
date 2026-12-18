#############################################################################################################################################
# perl print vs say with map - extra lines and poorly formatted, joined at end of printing / file produced in complex data structures part1 #
#############################################################################################################################################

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

###########################
# hash of array of hashes #
###########################

my $hoaoh = {
             'first' => [
                         {
                          a => 1,
                          b => 2,
                          c => 3,
                          d => 4
                         },
                         {
                          a => 5,
                          b => 6,
                          c => 7,
                          d => 8
                          },
                         ],
             'second' => [
                          {
                           a => 9,
                           b => 10,
                           c => 11,
                           d => 12
                          },
                         {
                          a => 13,
                          b => 14,
                          c => 15,
                          d => 16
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
say $fh map { "$_->{a}\t$_->{b}\t$_->{c}\t$_->{d}" } @{$hoaoh->{'first'}} ;
close $fh ;

############
# produces #
############

# 1	2	3	45	6	7	8

####################################
# or - using map in a foreach loop #
####################################

open (my $out,'>',"out2.txt") ;
foreach my $key (keys %{$hoaoh}) {
 say $out map { "$_->{a}\t$_->{b}\t$_->{c}\t$_->{d}" } @{$hoaoh->{$key}} ;
}

############
# produces #
############

# 9	10	11	1213	14	15	16
# 1	2	3	45	6	7	8

############################################################
# but - everything printed in loops is correctly formatted #
# no "\n" used                                             #
# no extra blank line produced                             #
# no poorly formatted, joined lines                        #
############################################################

open (my $outfh,'>',"out3.txt") ;
foreach my $key (keys %{$hoaoh}) {
 foreach my $array_key ( @{$hoaoh->{$key}} ) {
 my @slice = ('a','b','c','d') ;
  say $outfh "$key\t@{$array_key}{@slice}" ;
 }
}

############
# produces #
############
# first	1 2 3 4
# first	5 6 7 8
# second	9 10 11 12
# second	13 14 15 16

exit ;                         
