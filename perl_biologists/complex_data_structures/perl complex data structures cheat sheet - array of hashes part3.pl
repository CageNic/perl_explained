####################################################################
# perl complex data structures cheat sheet - array of hashes part3 #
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

# foreach my $element (@array) {
#	foreach my $key ( keys %{$element} ) {
#		say "$key\t$element->{$key}" ;
#	}    
# }

############
# produces #
############
# key3	1st_three
# key2	1st_two
# key1	1st_one
# key1	2nd_one
# key3	2nd_three
# key2	2nd_two

# or...(see data munging exercise 7)

# for (@array) {
# 	say join ( "\n" , %{$_} )
# }
############
# produces #
############
# key2
# 1st_two
# key1
# 1st_one
# key3
# 1st_three
# key3
# 2nd_three
# key1
# 2nd_one
# key2
# 2nd_two

###########################
# assign keys to variable #
###########################

foreach my $element (@array) {
 	foreach my $key ( keys %{$element} ) {
	my $var = $key ;
	say $key ;
	}    
}
############
# produces #
############
# key2
# key1
# key3
# key2
# key1
# key3

###########
# or map. #
###########

say join " " , map { "$_->{key1} $_->{key2} $_->{key3}" } @array ;

# or slice
my @slice = ('key1','key3') ;

foreach my $element (@array) {
	say join ('=>' , @{$element}{@slice} ) ;
	}    
