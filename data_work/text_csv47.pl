##################################
# perl text csv examined part 48 #
##################################

# using the parse and input_line_number to good effect
# print and warn produce different output results
# using if / else with print means correctly formatted lines are output
# and incorrecty formatted lines have error result printed

# cat best_practices.csv
########################
# 001,1000,'$1,000'                            
# 002,1001,'$11,00'                            
# 003,1002,'$12,00',                           
#'comma on previous end of line - and unknown  
# data on                                      
# this entry of data'                          
# 004,1003,'$14,00'                            

#!/usr/bin/perl ;
use strict ;
use warnings ;
use Text::CSV ;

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
	
	# input_line_number() from Text::CSV rather than $.
	
	# warn 'Line number ', $sales_data->input_line_number( ), " not valid: '$record'";
	print 'Line number ', $sales_data->input_line_number( ), " not valid: '$record'";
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
# 003,1002,'$12,00',
# Line number 4 not valid: ''comma on previous end of line - and unknown'data on
# Line number 6 not valid: 'this entry of data''004,1003,'$14,00'

