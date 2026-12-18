##################################################
# perl using push to create hash of arrays part2 #
##################################################

# from script
# perl recognizes the hash key and appends each array element to the relevant key
# when there is more a pair to split on (as per part1)...
# can use shift to get first element as key
# then push the array onto the hash key (created by push)

#!/usr/bin/perl
use strict ;
use warnings ;
use feature 'say' ;
use Data::Dumper ;

my %hotdog ; # hash to hold arrays
my @rules = (
             "optional:ketchup:relish",
             "requires:mustard:salad",
             "requires:onion:radish",
             "optional:salt",
             "requires:bread",
             "optional:pepper" 
            );
foreach my $thing ( @rules ) 
{
 my @array = split (/:/ , $thing) ;

# create hash of array - pushing hash array elements onto key
# because it is a hash of arrays - @{ $hotdog{ $hash_key} }
# don't need to push an array reference (scalar) - can push the array
 
 my $hash_key = shift @array ; 
 push @{ $hotdog{ $hash_key} } , @array ;
}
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
# optional =>  ketchup relish salt pepper
# requires =>  mustard salad onion radish bread
# VAR1 = {
#          'optional' => [
#                          'ketchup',
#                          'relish',
#                          'salt',
#                          'pepper'
#                        ],
#          'requires' => [
#                          'mustard',
#                          'salad',
#                          'onion',
#                          'radish',
#                          'bread'
#                        ]
#        };
#
# ketchup