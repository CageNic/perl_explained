##################################
# perl text csv examined part 33 #
##################################

#####################
# List::Util module #
#####################

# sum columns going across
# 3 methdds
# 1st a slice - but the entire array as an array slice
# 2nd - a slice with specific columns
# 3rd - the array - no slice method 

###################
# cat numbers.csv #
###################
# 1,2,3,4
# 2,4,6,8
# 3,6,9,12
# 4,8,12,16


#!/usr/bin/perl
use strict ;
use warnings ;
use Text::CSV ;
use feature 'say' ;
use List::Util 'sum' ;

my @array ;
my $csv = Text::CSV->new({sep_char => ','}) ; 
my $file = 'numbers.csv' ;
open (my $fh,'<',$file) ;
while (my $lines = <$fh>) {
	chomp $lines ;
	if ($csv->parse($lines)) {
		@array = $csv->fields();
		say "$lines: " , sum @array[0..$#array] ;
		say "2nd and 4th column: " , sum @array[1,3] ;
		say "$lines: " , sum @array ;
	}
	else {
		say "Can't parse line: $lines" ;
	}
}
close $fh ;
exit ;
############
# produces #
############
1,2,3,4: 10
2nd and 4th column: 6
1,2,3,4: 10
2,4,6,8: 20
2nd and 4th column: 12
2,4,6,8: 20
3,6,9,12: 30
2nd and 4th column: 18
3,6,9,12: 30
4,8,12,16: 40
2nd and 4th column: 24
4,8,12,16: 40