####################################################################
# perl complex data structures cheat sheet - array of hashes part1 #
####################################################################

# declared array of hashes - not an array reference

#!/usr/bin/perl
use strict ;
use warnings ;
use Data::Dumper ;
use feature 'say' ;



my @array = (
             {
				1 => 'one' ,
				2 => 'two' ,
				3 => 'three'
			 } ,
			 {
			    1 => 'one' ,
			    2 => 'two' ,
			    3 => 'three' 
			 }
			) ;
say Dumper (\@array) ;

# these work 
say $array[0]{1} ;
say $array[0]->{1} ;

# these do not work
say $array->[0]{1} ;
say $array->[0]->{1} ;
