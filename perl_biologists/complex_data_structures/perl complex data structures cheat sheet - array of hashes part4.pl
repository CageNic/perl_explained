####################################################################
# perl complex data structures cheat sheet - array of hashes part4 #
####################################################################

################################################
# using a while loop instead of a foreach loop #
################################################

#!/usr/bin/perl
use strict ;
use warnings ;
use Data::Dumper ;
use feature 'say' ;

my @AoH = (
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
my $i=0;
while($i <= $#AoH) {
	
	######################################################################
	# create a hash inside the array in order to get specific key values #
	######################################################################
	
	my %inner_hash = %{$AoH[$i]} ;
	print $inner_hash{key1} , "\n" ;

########################
# print the key values #
########################
	
while(my ($key, $val) = each % {$AoH[$i]}) {
	print("$key => $val\t");
	print $key ;
	}
$i++;
print "\n" ;
}
############
# produces #
############
# 1st_one
# key2 => 1st_two key2key3 => 1st_three   key3key1 => 1st_one     key1
# 2nd_one
# key2 => 2nd_two key2key1 => 2nd_one     key1key3 => 2nd_three   key3
