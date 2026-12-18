##################################################
# perl using push to create hash of arrays part1 #
##################################################

# from script
# perl recognizes the hash key and appends each array element to the relevant key

#!/usr/bin/perl
use strict ;
use warnings ;
use feature 'say' ;

my %hotdog ; # hash to hold arrays
my @rules = (
             "optional:ketchup",
             "requires:mustard",
             "requires:onion",
             "optional:salt",
             "requires:bread",
             "optional:pepper" 
            );
foreach my $thing ( @rules ) 
{
 my ( $hash_key, $hash_array_element ) = split (/:/ , $thing) ;

# create hash of array - pushing hash array elements onto key

 push @{ $hotdog{$hash_key} } , $hash_array_element ;
}
foreach my $rule ( sort keys %hotdog ) 
{
 say "$rule =>  @{ $hotdog{$rule} }" ;
}
exit ;
############
# produces #
############
# optional =>  ketchup salt pepper
# requires =>  mustard onion bread
