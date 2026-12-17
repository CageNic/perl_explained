################################
# perl text csv examined part6 #
################################

# array of arrays 

# Dave Cross methods

###########################################################################
# reading of csv file using getline and array reference in the while loop #
###########################################################################

# pushing each array reference onto an array
# to create an array of arrays

##########################################
# no need for csv->parse and csv->fields #
##########################################

#!/usr/bin/perl
use strict ;
use warnings ;
use Text::CSV ;
use Data::Dumper ;
use Carp ;
use feature 'say' ;

my $csv = Text::CSV->new(
                          { sep_char => ',', 
                            binary => 1,
                            auto_diag => 1
                          }
                        ) ;
my $file = 'csv4.csv' ;
my @array ;
open (my $data,'<:encoding(utf8)',$file) or croak "Cannot open $file" ;
while ( my $array_ref = $csv->getline($data) ) {
	push (@array , $array_ref) ;
	}
# close while loop
	if (not $csv->eof) {  # or unless ($csv-eof)
	$csv->error_diag ;
        
        # or...$csv_>eof or $csv->error_diag() ;
	}
close $data or croak "Unable to close $file after reading" ;
say scalar @array ;
say scalar @array , " rows in $file" ;

# if there is a header row...

# say scalar (@array) -1 " rows in $base (excluding header row)" ;

say Dumper (\@array) ;
exit ;
############
# produces #
############
# 4
# 4 rows in csv4.csv
# $VAR1 = [
#          [
#            'Tudor',
#            'Vidor',
#            '10',
#            'Hapci'
#          ],
#          [
#            'Szundi',
#            'Morgo',
#            '7',
#            'Szende'
#          ],
#          [
#            'Kuka',
#            'Hofeherke, alma',
#            '100',
#            'Kiralymo'
#          ],
#          [
#            'Boszorkany',
#            'Herceg',
#            '9',
#            'Meselo'
#          ]
#        ];
