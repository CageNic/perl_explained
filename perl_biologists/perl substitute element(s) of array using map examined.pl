#########################################################
# perl substitute element/s of array using map examined #
#########################################################

#!/usr/bin/perl
use strict ;
use warnings ;

my @array = qw(moon noon soon goon) ;

@array = map { $_ =~ s/oon/un/g; $_ } @array;

print join (',' , @array) , "\n" ;
exit ;
############
# produces #
############
# mun,nun,sun,gun
