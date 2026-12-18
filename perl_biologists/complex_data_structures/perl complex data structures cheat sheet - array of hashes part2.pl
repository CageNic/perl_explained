####################################################################
# perl complex data structures cheat sheet - array of hashes part2 #
####################################################################

# declared array of hashes - not an array reference

#!/usr/bin/perl
use strict ;
use warnings ;
use Data::Dumper ;
use feature 'say' ;

my @array = (
             {
				key1 => '1st_one' ,
				key2 => '1st_two' ,
				key3 => '1st_three'
			 } ,
			 {
			    key1 => '2nd_one' ,
			    key2 => '2nd_two' ,
			    key3 => '2nd_three' 
			 }
			) ;
say Dumper (\@array) ;

foreach my $element (@array) {
	
	# works
	say $element->{key1} ;
	
	# doesn't work
	# say $element{key1}
	
	########################################
	# assign the key1 values to a variable #
	########################################
	my $var_key1_values = $element->{key1} ;
	say $var_key1_values ;
}
