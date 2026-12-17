################################
# perl text csv examined part5 #
################################

# perl maven methods

###########################################################################
# reading of csv file using getline and array reference in the while loop #
###########################################################################

# correctly formatted csv file
# Kuka,"Hofeherke,
# alma",100,Kiralymo

##########################################
# no need for csv->parse and csv->fields #
##########################################

#==============#
# cat csv4.csv #
#==============#

# Tudor,Vidor,10,Hapci
# Szundi,Morgo,7,Szende
# Kuka,"Hofeherke, alma",100,Kiralymo
# Boszorkany,Herceg,9,Meselo

#!/usr/bin/perl
use strict ;
use warnings ;
use Text::CSV ;
use Data::Dumper ;
use feature 'say' ;

my $csv = Text::CSV->new(
                          { sep_char => ',', 
                            binary => 1,
                            auto_diag => 1
                          }
                        ) ;
my $file = 'csv4.csv' ;

open (my $data,'<:encoding(utf8)',$file) or die "Cannot open $file; $!\n" ;
while ( my $array_ref = $csv->getline($data) ) {
	say "$array_ref->[0],$array_ref->[1],$array_ref->[2]" ;
	}
# close while loop
	if (not $csv->eof) {  # or unless ($csv-eof)
	$csv->error_diag ;
	}
close $data ;
exit ;
############
# produces #
############
# Tudor,Vidor,10
# Szundi,Morgo,7
# Kuka,Hofeherke, alma,100
# Boszorkany,Herceg,9
