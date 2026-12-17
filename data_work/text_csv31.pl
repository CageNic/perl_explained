##################################
# perl text csv examined part 32 #
##################################

#########################
# Number::Format module #
#########################

# (to unformat the comma - thousands separator in the SALES column)
# Perl does not recognize "," as a numeric value
# it gives error output - and assumes the number is a string

# without module use
# $sum += $line->{SALES} ;
# Argument "100,000" isn't numeric in addition (+) at perl_csvWhatever.pl line 46,
#  <$csv_fh> line 2.
# Argument "100,000" isn't numeric in addition (+) at perl_csvWhatever.pl line 46,
#  <$csv_fh> line 3.
# Argument "50,000" isn't numeric in addition (+) at perl_csvWhatever.pl line 46,
# <$csv_fh> line 4.
# Argument "150,000" isn't numeric in addition (+) at perl_csvWhatever.pl line 46,
#  <$csv_fh> line 5.
# Total sales: 400

# we could use s/,//g
# but a module gives greater flexibility and can format outputs if further munging required
# the thousands separator is declared (is per data in the file)
# we 'unformat' it and Perl reads it with no ','
# we 'reformat' it for printing once the 'unformatted' calculations have been done

#############
# bands.csv #
#############
# ID,BAND,SALES,FORMAT
# 1,Nirvana,'100,000',mp3
# 2,Pearl Jam,'100,000',ogg
# 3,Soundgarden,'50,000',flac
# 4,Alice In Chains,'150,000',CD

# sum the sales
# get average sales

#!/usr/bin/perl
use strict ;
use warnings ;
use Text::CSV ;
use Tie::Handle::CSV ;
use Number::Format 'unformat_number' ;
use feature 'say' ;

my $file = 'bands.csv' ;
my $sum   = 0 ;
my $count = 0 ;
my $de ;

my $csv    = Text::CSV->new({sep_char => ',', binary => 1, utf8 => 1, allow_loose_quotes => 1}) ;
my $csv_fh = Tie::Handle::CSV->new(file => $file, header => 1, csv_parser => $csv) ;
die unless -f $file ;

while (my $line = <$csv_fh>) {
	$count++ ;
	$de = Number::Format->new(-thousands_sep   => ',') ;
	my $unformatted = $de->unformat_number($line->{SALES});
    $sum += $unformatted ;
}
close $csv_fh ;

say "Total sales: $sum" ;

my $average_sales = $sum / $count ;

say "Average total sales: $average_sales" ;

##################################
# put the ',' back in the number #
##################################

my $formatted = $de->format_number($average_sales) ;
say "Average total sales: $formatted" ;
exit ;
############
# produces #
############
# Total sales: 400000
# Average total sales: 100000
# Average total sales: 100,000
