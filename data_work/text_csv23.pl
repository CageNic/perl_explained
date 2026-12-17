##################################
# perl text csv examined part 24 #
##################################

###################################################
# translate a csv file into a perl data structure #
###################################################

##############################################################
# what not to do...getting it wrong with $hash_ref->{City}++ #
##############################################################

# as per part 23 - identify duplicates
# using an alternative method - getline_hr
# so that column names are the keys of the hash
# $hash_ref->{City}
# $hash_ref->{City}++ ;

########
# hash #
########

# what to do with duplicates
# assuming USA Los Angeles is a duplicate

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

my $file = 'city_data.csv' ;
croak "Could not locate file" unless -f $file ;

my $csv = Text::CSV->new( {binary => 1, sep_char => ','} ) ;
croak "Cannot use CSV module" if $csv->error_diag() ;


open (my $in,'<',$file) or croak "Unable to open $file" ;
my $header = $csv->getline($in) ;
$csv->column_names( @{$header} ) ;

my $hash_ref ;
while ( $hash_ref = $csv->getline_hr($in) ) {

        # this is not ok
        # it changes the last letter in each city
        # by changing it to the next letter in the alphabet
	
        $hash_ref->{City}++ ;
        
        # this is ok just to print
	say $hash_ref->{City} ;
}
$csv->eof or $csv->error_diag() ;
close $in or croak "Cannot close $file" ;

foreach my $key ( keys %{$hash_ref} ) {
	 say "City: $key appears $hash_ref->{$key} times in the data" if $hash_ref->{$key} > 1 ;
	}
exit ;
############
# produces #
############
# 1
# Londoo
# Glasgox
# Munici
# Madrie
# Parit
# 1

