################################
# perl text csv examined part2 #
################################

# perl maven methods

#############################
# basic reading of csv file #
#############################

# reading an incorrectly formatted csv file
# giving an error report of the incorrect format 

####################################
# using csv->parse and csv->fields #
####################################

#######################################################
# treating each line of csv file as a line            #
# using $csv-parse and $csv->fields to split on comma #
# assigning the fields to arrays                      #
#######################################################

#==============#
# cat csv1.csv #
#==============#

# Tudor,Vidor,10,Hapci
# Szundi,Morgo,7,Szende
# Kuka,"Hofeherke, alma,100,Kiralymo
# Boszorkany,Herceg,9,Meselo

# notice the "Hofeherke, alma - only 1 quote mark

#!/usr/bin/perl
use strict ;
use warnings ;
use Text::CSV ;
use Data::Dumper ;
use feature 'say' ;

my $csv = Text::CSV->new({sep_char => ','}) ; # defaults to , but nice to emphasise
my $file = 'csv1.csv' ;

open (my $data,'<',$file) or die "Cannot open $file; $!\n" ;
while (my $lines = <$data>) {
	chomp $lines ;
	if ($csv->parse($lines)) {
	my @columns = $csv->fields() ; # fields function 
                                     # what perl considers a field / column
	say "$columns[0],$columns[1],$columns[2]" ;
	}
	else {
	warn "Line could not be parsed $lines\n" ; # the line not parsed as csv
	}
}
close $data ;
exit ;
############
# produces #
############
# Tudor,Vidor,10
# Szundi,Morgo,7
# Line could not be parsed Kuka,"Hofeherke, alma,100,Kiralymo
# Boszorkany,Herceg,9
