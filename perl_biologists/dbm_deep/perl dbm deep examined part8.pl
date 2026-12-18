####################
# DBM::Deep part 8 #
####################

#!/usr/bin/perl
use strict ;
use warnings ;
use DBM::Deep ;
use feature 'say' ;

#############
# create it #
#############

# create a hash ref to an array ref - hash ref of array ref
# create a hash ref to a hash ref   - hash ref of hash ref

my $hash = DBM::Deep->new("foo.db") ;
$hash->{my_array}  = [1..5] ;
$hash->{my_scores} = {
	                  fred   => 205 ,
	                  barney => 195 ,
	                  dino   => 30
				     } ;
###############				     
# update fred #
###############
			     
my $hash = DBM::Deep->new("foo.db") ;
$hash->{my_scores} = {fred   => 215} ;				     

################
# retreieve it #
################

my $hash = DBM::Deep->new("foo.db") ;
say join ( ", ", @{hash->{my_array}} ) ;

# get to my_scores immediately with one loop #

for ( sort keys %{$hash->{my_scores}} )
	say "$_ \t $hash->{my_scores}->{$_}" ;
}
############
# produces #
############
# 1, 2, 3, 4, 5
# barney	195
# dino	30
# fred	215
