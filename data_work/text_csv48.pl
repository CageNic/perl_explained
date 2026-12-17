##################################
# perl text csv examined part 49 #
##################################

# using the parse and input_line_number to good effect
# using if next to incorrectly formatted lines 

# cat best_practices.csv
################################################
# 001,1000,'$1,000'                            #
# 002,1001,'$11,00'                            #
#003,1002,'$12,00',                            #
#'comma on previous end of line - and unknown   #
#data on                                       #
# this entry of data'                          #
# 004,1003,'$14,00'                            #
################################################

#!/usr/bin/perl ;
use strict ;
use warnings ;
use Text::CSV ;

# Specify format...
my $csv_format = Text::CSV_XS->new({
                                    sep_char => ',',
                                    quote_char => "'"
                                   });
open (my $sales_data,'<','best_practices.csv') or die $! ;
while (my $record = <$sales_data>) {
chomp $record ;
# verify record is correctly formatted
# using parse option from Text::CSV
# and if not rather than unless

if (!$csv_format->parse($record)) {
	next ;
	}
	else {
		print $record , "\n" ;
	}
}
close $sales_data ;
exit ;
############
# produces #
############
# 001,1000,'$1,000'
# 002,1001,'$11,00'
003,1002,'$12,00',
# data on
# 004,1003,'$14,00'


