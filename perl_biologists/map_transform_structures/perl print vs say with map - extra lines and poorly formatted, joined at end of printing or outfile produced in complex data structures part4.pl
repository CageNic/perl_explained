#############################################################################################################################################
# perl print vs say with map - extra lines and poorly formatted, joined at end of printing / file produced in complex data structures part4 #
#############################################################################################################################################

# so to correct...
# we use print and "\n" (which unlike 'say') doesn't have "\n" incorporated


#!/usr/bin/perl
use strict ;
use warnings ;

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
print $fh map { "$_->{a} @{$_->{b}}\n" } @{$hoaoh->{'first'}} ;
close $fh ;

############
# produces #
############

# 1 hello there
# 5 hi there

###############################
# using map in a foreach loop #
###############################

open (my $out,'>',"out2.txt") ;
 foreach my $key (keys %{$hoaoh}) {
  print $out map { "$_->{a} @{$_->{b}}\n" } @{$hoaoh->{$key}} ;
}

############
# produces #
############

# 1 hello there
# 5 hi there
# 9 howdy partner
# 13 good day

#################################################################################################
# and even with the loops which also formatted correctly without "\n" and 'say' (parts 1 and 2) #
# "\n" and print also produce correctly formatted output                                        #
#################################################################################################

open (my $outfh,'>',"out3.txt") ;
foreach my $key (keys %{$hoaoh}) {
 foreach my $array_key ( @{$hoaoh->{$key}} ) {
   print $outfh "$key\t$array_key->{a} @{$array_key->{b}}\n" ;
 }
}

############
# produces #
############
# second	9 howdy partner
# second	13 good day
# first	1 hello there
# first	5 hi there


exit ;                         
