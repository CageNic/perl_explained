##################################################
# perl using push to create hash of arrays part3 #
##################################################

# from file
# perl recognizes the hash key and appends each array element to the relevant key
# when there is more a pair to split on (as per part1)...
# can use shift to get first element as key
# then push the array onto the hash key (created by push)

# cat file.txt
# ============
# optional:ketchup:relish
# requires:mustard:salad
# requires:onion:radish
# optional:salt
# requires:bread
# optional:pepper

#!/usr/bin/perl
use strict ;
use warnings ;
use feature 'say' ;
use Data::Dumper ;

my %hotdog ; # hash to hold arrays
open (my $fh , "<" , "file.txt") ;
while (my $lines = <$fh>) 
{
 chomp $lines ;
 my @array = split (/:/ , $lines) ;

# create hash of array - pushing hash array elements onto key
# because it is a hash of arrays - @{ $hotdog{ $hash_key} }
# don't need to push an array reference (scalar) - can push the array
 
 my $hash_key = shift @array ; 
 push @{ $hotdog{ $hash_key} } , @array ;
}
close $fh ;
foreach my $rule ( sort keys %hotdog ) 
{
 say "$rule =>  @{ $hotdog{$rule} }" ;
}
say Dumper (\%hotdog) ;
say $hotdog{'optional'}[0] ;
exit ;














############
# produces #
############
# $VAR1 = {
#          'requires' => [
#                          'mustard',
#                          'salad',
#                          'onion',
#                          'radish',
#                          'bread'
#                        ],
#          'optional' => [
#                          'ketchup',
#                          'relish',
#                          'salt',
#                          'pepper'
#                       ]
#        };
# ketchup