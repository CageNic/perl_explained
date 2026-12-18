#####################################################################################
# perl complex data structures cheat sheet examined - hash of hash of arrays part11 #
#####################################################################################

# using a foreach loop and a while loop

# note the easy syntax of the array - @$v ( or @{$v} )

# note the - while (my ($k, $v) = each %{ $hash{$key} }) {

# whereas on a standard hash it would be - while (my ($k, $v) = each %hash) {

#!/usr/bin/perl
use strict;
use warnings;

my $string1 = "string1" ;
my $string2 = "string2" ;

my %hash = (
    a => { 
          b => [ 
                $string1,
                $string2 
               ],
         },
    c => {
          d => [
                $string1,
                $string2
               ],
          }
);

for my $key (keys %hash) {
    while (my ($k, $v) = each %{ $hash{$key} }) {
        print join ( ", ", "outerkey: $key", "innerkey: $k", "array: @$v" ) , "\n" ;
    }
}
############
# produces #
############
# outerkey: c, innerkey: d, array: string1 string2
# outerkey: a, innerkey: b, array: string1 string2

# so we can use if conditions on outer and/or inner keys

for my $key (keys %hash) {
    while (my ($k, $v) = each %{ $hash{$key} }) {
		if ($k eq "b") {
			print join ( ", ", "outerkey: $key", "innerkey: $k", "array: @$v" ) , "\n" ;
		}
    }
}
############
# produces #
############
# outerkey: a, innerkey: b, array: string1 string2
