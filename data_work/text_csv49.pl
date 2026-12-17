##################################
# perl text csv examined part 50 #
##################################

# from part 49...
# although we skip incorrectly formatted lines
# we are still left with an unwanted line...

# (this one)...
# data on

# we create columns with the fields option
# and specify that a 2nd column has to exist
# in order for the line to be printed

# and we do this in the else condition
# which has an if condition inside it...
# because the else condition follows the original if condition
# of asking whether the lines are correctly formatted

# cat best_practices.csv
################################################
# 001,1000,'$1,000'                            #
# 002,1001,'$11,00'                            #
# 003,1002,'$12,00',                           #
#'comma on previous end of line - and unknown  #
# data on                                      #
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
		my ($id,$sale,$price) = $csv_format->fields() ;
		
		# if the 2nd column exists, print the lines
		if ($sale) {
			print $record , "\n" ;
		}
	}
}
close $sales_data ;
exit ;
############
# produces #
############
# 001,1000,'$1,000'
# 002,1001,'$11,00'
# 003,1002,'$12,00',
# 004,1003,'$14,00'


