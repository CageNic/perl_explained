##################################
# perl text csv examined part 23 #
##################################

###################################################
# translate a csv file into a perl data structure #
###################################################

########
# hash #
########

# what to do with duplicates
# assuming USA Los Angeles is a duplicate

# we don't need the header...as we only need a key and count of that key
# we take the fourth column (City) as the key - and print any entries
# where it appears more than once

#===================#
# cat city_data.csv #
#===================#
# Country,Status,Number,City,Comments
# USA,Yes	1000,Los Angeles,It's hot here
# UK,Yes,2000,London,It's cold here
# UK,Yes,500,Glasgow,It's cold here too
# Germany,No,3000,Munich,It's lovely here
# Spain,No,150,Madrid,He said “It's so lovely here and the food is good”
# France,No,200,Paris,“I think it is nice here”
# USA,No,2000,Los Angeles,It's hot here

#!/usr/bin/perl
use strict ;
use warnings ;
use Text::CSV ;
use Carp ;
use feature 'say' ;

my %hash ;
my $file = 'city_data.csv' ;
croak "Could not locate file" unless -f $file ;

my $csv = Text::CSV->new( {binary => 1, sep_char => ','} ) ;
croak "Cannot use CSV module" if $csv->error_diag() ;


open (my $in,'<',$file) or croak "Unable to open $file" ;

# remove the header row from the data, so that the while loop runs through
# and doesn't use it as a key/value of the hash

my $header_skip = $csv->getline($in) ; # array reference
say join ( ",",@{$header_skip} ) ;
say "" ;

while ( my $array_ref = $csv->getline($in) ) {
	$hash{$array_ref->[3]}++ ;
}
$csv->eof or $csv->error_diag() ;
close $in or croak "Cannot close $file" ;

foreach my $key (keys %hash) {
	say "City: $key appears $hash{$key} times in the data" if $hash{$key} > 1 ;
	}
exit ;
############
# produces #
############
