
#############################################################
# perl print hash with map instead of foreach loop examined #
#############################################################

#!/usr/bin/perl
use strict ;
use warnings ;
use Data::Dumper ;

my %hash = (
            1 => 'one' ,
            2 => 'two' ,
            3 => 'three'
           ) ;

my @aoh = \%hash ;

# or...push (my @aoh , \%hash) ;

print Dumper (\@aoh) ;

print join (" " ,  map { $_ => $hash{$_} } keys %hash ) , "\n" ;

print join (" " , %hash) , "\n" ;

exit ;
############
# produces #
############
# $VAR1 = [
#          {
#            '3' => 'three',
#            '2' => 'two',
#            '1' => 'one'
#          }
#        ];
# 3 three 2 two 1 one
# 3 three 2 two 1 one