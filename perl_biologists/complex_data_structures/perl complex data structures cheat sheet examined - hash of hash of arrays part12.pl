#####################################################################################
# perl complex data structures cheat sheet examined - hash of hash of arrays part12 #
#####################################################################################

# using 2 while loops

# note the easy syntax of the array - @$v ( or @{$v} )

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


while (my ($ok, $ov) = each %hash) {
    while (my ($ik, $iv) = each %{$ov} ) {
        print join ( "," , $ok , $ik , @{$iv} ) , "\n" ;
    }
}
############
# produces #
############
# c,d,string1,string2
# a,b,string1,string2

# so we can use if conditions on outer and/or inner keys

while (my ($ok, $ov) = each %hash) {
    while (my ($ik, $iv) = each %{$ov} ) {
		if ($ik eq "b") {
        print join ( "," , $ok , $ik , @{$iv} ) , "\n" ;
		}
	}
}
############
# produces #
############
# a,b,string1,string2

# we can also easily count the elements of the arrays simply by applying scalar to @{$iv}
# we use a nested if condition (which is the same as writing if and if)
# we check if the inner key is b - and if it is we count its array elements

while (my ($ok, $ov) = each %hash) {
    while (my ($ik, $iv) = each %{$ov} ) {
		if ($ik eq "b") {
			if (scalar @{$iv} < 2) {
				print "b has less than 2 array elements" , "\n" ;
				}
			}
			else {
				print "b has 2 or more array elements" , "\n" ;
			}
	}
}
############
# produces #
############
# b has 2 or more array elements

