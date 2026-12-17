##################################
# perl text csv examined part 31 #
##################################

#########################################################################################################################
# using escape_char => undef and allow_loose_quotes => 1 to prevent errors reported in output and to parse the file      #
# note that if the data is poorly formatted - there is little opportunity to identify specific fields with any accuracy #
#########################################################################################################################

# test.csv has lines 1 and 3 with the line in quote marks, and for line 1...certain fields also in quote marks
# line 2 is correctlty formatted
# line 4 has the entire line in single quotes

# line 5 also has the line in in quote marks - like lines 1 and 3, some fields are quoted
# but the difference being...each field in line 5 is accurately quoted within the , delimiters
# and the quote marks do not stray into other fields

# line 6 has the 5th field in single quotes

##########################################
# cat test.csv                           #
##########################################
# "1,no,yes,"I think so","today, is ok"" #
# 2,yes,no,think so, today is ok         #
# "3,no,yes,think so, today is ok"       #
# '4,yes,no,think so, today is ok'       #
# "5",yes,no,"think so",""today is ok""  #
# 6,no,yes,think so,'today is ok'        #
##########################################

##############################################################
# not using escape_char => undef and allow_loose_quotes => 1 #
##############################################################
# CSV_XS ERROR: 2011 - ECR - Characters after end of quoted field @ rec 0 pos 12 field 1
# "1,no,yes,"I think so","today, is ok""
# 2,yes,no,think so, today is ok
# "3,no,yes,think so, today is ok"
# '4,yes,no,think so, today is ok'
# CSV_XS ERROR: 2011 - ECR - Characters after end of quoted field @ rec 4 pos 25 field 5
# "5",yes,no,"think so",""today is ok""
# 6,no,yes,think so,'today is ok'

# it complains that rec 0 (line 1) pos 12 field 1
# looking at the line... 
# "1,no,yes,"I think so","today, is ok""

# it doesn't like "1,no,yes,"
# even though the leading quote has a matching end quote
# it is interpreted as "1,no,yes,"
# and expects "1,no,yes",

# it complains that rec 4 (line 5) pos 25 field 5
# looking at the line...it doesn't like the double double quotes
# the end quote is not a result of a closing quote - i.e. it's not a matching quote
#...to any beginning quote - there isn't one

#################################################################################
# how to supress error messages - escape_char => undef, allow_loose_quotes => 1 #
#################################################################################

# note - this is only advisable if wanting to print the line
# any parsing into fields etc. results in errors, as the quoting is being ignored

#!/usr/bin/perl
use strict ;
use warnings ;
use Text::CSV_XS ;
use Data::Dumper ;
use feature 'say' ;

my $filename = 'test.csv' ;
open (my $fh,'<',$filename) or die $! ;

my $csv = Text::CSV_XS->new (
                             {
							  sep_char => ',',  binary => 1,
	                          eol => "\n",      auto_diag => 1,
	                          decode_utf8 => 1, escape_char => 1,
	                          allow_loose_quotes => 1
	                          }
	                        );
########################
# start the while loop #
########################

while (my $lines = <$fh>) {
	chomp $lines ;
    $csv->parse($lines) ;
    my @array = $csv->fields() ;
    say $array[0] ;
    # say $lines ;
}
close $fh ;
exit ;
############
# produces #
############
# "1,no,yes,"I think so","today, is ok""
# 2,yes,no,think so, today is ok
# "3,no,yes,think so, today is ok"
# '4,yes,no,think so, today is ok'
# "5",yes,no,"think so",""today is ok""
# 6,no,yes,think so,'today is ok'

############################################
# and if testing to print the first column #
############################################
# ,no,yes,"I think so
# 2
# 3,no,yes,think so, today is ok
# '4
# 5
# 6
#############
# using escape_char => undef, allow_loose_quotes => 1 does not parse fields correctly
# if the data is poorly formatted - it needs fixing
# it treats the whole string of lines 1 and 3 (surrounded by quotes) as a single field



