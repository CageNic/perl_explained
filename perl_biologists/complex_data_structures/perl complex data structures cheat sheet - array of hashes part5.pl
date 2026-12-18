####################################################################
# perl complex data structures cheat sheet - array of hashes part5 #
####################################################################

# array of hashes reference

#########################################################
# using a foreach loop for arrayy - while loop for hash #
#########################################################

#!/usr/bin/perl
use strict ;
use warnings ;
use feature 'say' ;

my $AoH = [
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
			] ;
	
say join ( "\n" , map { $_->{key1} }  @{$AoH} ) ;

############
# produces #
############
# 1st_one
# 2nd_one

foreach my $element (@{$AoH}) {
  while(my($k, $v) = each %{$element}) {
	
	############################################
	# each key value printed in turn goes here #
	############################################
	 
	say "$k\t$v" ; 
  }
############
# produces #
############
key3    1st_three
key1    1st_one
key2    1st_two
key3    2nd_three
key2    2nd_two
key1    2nd_one

  ###############################################
  # printing individual keys / values goes here #
  ###############################################
  
  say "$element->{key1},$element->{key2},$element->{key3}" ;
}
############
# produces #
############
1st_one,1st_two,1st_three
2nd_one,2nd_two,2nd_three

