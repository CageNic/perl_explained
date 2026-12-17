##################################
# perl text csv examined part 22 #
##################################

###################################################
# translate a csv file into a perl data structure #
###################################################

###################
# array of arrays #
###################

# header not taken into consideration

# how it works - each line is an array reference pushed onto an array
# each array inside the array is a line from the csv file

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
use Data::Dumper ;
use Carp ;
use feature 'say' ;

my $file = 'city_data.csv' ;
croak "Could not locate file" unless -f $file ;

my $csv = Text::CSV->new( {binary => 1, sep_char => ','} ) ;
croak "Cannot use CSV module" if $csv->error_diag() ;

open (my $in,'<',$file) or croak "Unable to open $file" ;
my @array ;
while ( my $array_ref = $csv->getline($in) ) {
	push (@array,$array_ref) ;
}
$csv->eof or $csv->error_diag() ;
close $in or croak "Cannot close $file" ;

say Dumper (\@array) ;
exit ;
############
# produces #
############
$VAR1 = [
          [
            'Country',
            'Status',
            'Number',
            'City',
            'Comments'
          ],
          [
            'USA',
            'Yes',
            '1000',
            'Los Angeles',
            'It\'s hot here'
          ],
          [
            'UK',
            'Yes',
            '2000',
            'London',
            'It\'s cold here'
          ],
          [
            'UK',
            'Yes',
            '500',
            'Glasgow',
            'It\'s cold here too'
          ],
          [
            'Germany',
            'No',
            '3000',
            'Munich',
            'It\'s lovely here'
          ],
          [
            'Spain',
            'No',
            '150',
            'Madrid',
            "He said \x{201c}It's so lovely here and the food is good\x{201d}"
          ],
          [
            'France',
            'No',
            '200',
            'Paris',
            "\x{201c}I think it is nice here\x{201d}"
          ],
          [
            'USA',
            'No',
            '2000',
            'Los Angeles',
            'It\'s hot here'
          ]
        ];
