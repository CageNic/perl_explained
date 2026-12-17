##################################
# perl text csv examined part 35 #
##################################

# sum all columns part1
# no modules (List::Util) required

# note that not using Text::CSV for the example
# the examples concentrate on the methods used to get totals
# use Text::CSV accordingly using same methods on .csv files

#!/usr/bin/perl
use strict ;
use warnings ;
use feature 'say' ;

# version 1 - declaring $index++ inside [ ]

my @totals ;

# while (my $lines = <DATA>) {
#	chomp $lines  ;
#	my $index = 0 ;
#	my @array = split (/,/,$lines) ;
#	foreach my $element (@array) {
#		$totals[$index++] += $element ;
#	}
# }
# say join (",",@totals) ;

############
# produces #
############
# 22,26,30

# version 2 - declaring $index++ not using [$index++]

while (my $lines = <DATA>) {
	chomp $lines  ;
	my $index = 0 ;
	my @array = split (/,/,$lines) ;
	foreach my $element (@array) {
		$totals[$index] += $element ;
		$index++ ;
	}
}
say join (",",@totals) ;
exit ;

############
# produces #
############
# 22,26,30

__DATA__
1,2,3
4,5,6
7,8,9
10,11,12