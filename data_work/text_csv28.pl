##################################
# perl text csv examined part 29 #
##################################

###################################################
# translate a csv file into a perl data structure #
###################################################

############################################################
# using the delete function for already existing hash keys #
############################################################

####################
# getting it wrong #
####################

##################
# hash of hashes #
##################

# creating a 'reject' file with duplicate contents
# using scalar keys to get a count of unique and rejected (keys)
# Los Angeles is rejected as it appears twice in the data

# this line...
# $overwritten_data{$key} = delete $data{$key} if ( exists $data{$key} ) ;
# is an excellent method of testing whether the key has already been seen in another hash
# but it has to be placed in the correct order in the while loop

# while ( my $hash_ref = $csv->getline_hr($in) ) {
#	my $key = $hash_ref->{City} ;
#	$data{$key} = $hash_ref ;
# $overwritten_data{$key} = delete $data{$key} if ( exists $data{$key} ) ;

# in this order - $data{$key} is created - 1 key at a time in the loop
# when $overwritten_$data{$key} looks if it exists in $$data{$key}
# it always will - as $data{$key} comes first in the loop
# and so it always deletes from $data{$key} - leaving $data{$key} empty
# and $overwritten_key full

##############
# getline_hr #
##############

# so that column names are the keys of the hash

###########################
# hash of array of hashes #
###########################

#===================#
# cat city_data.csv #
#===================#
# Country,Status,Number,City,Comments
# USA,Yes,1000,Los Angeles,It's hot here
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
use Data::Dumper ;
use feature 'say' ;

my $file = 'city_data.csv' ;
croak "Could not locate file" unless -f $file ;

my $csv = Text::CSV->new( {binary => 1, sep_char => ','} ) ;
croak "Cannot use CSV module" if $csv->error_diag() ;


open (my $in,'<',$file) or croak "Unable to open $file" ;
my $header = $csv->getline($in) ;
$csv->column_names( @{$header} ) ;

my %data ;
my %overwritten_data ;
while ( my $hash_ref = $csv->getline_hr($in) ) {
	my $key = $hash_ref->{City} ;
	$data{$key} = $hash_ref ;
	$overwritten_data{$key} = delete $data{$key} if ( exists $data{$key} ) ;
}
$csv->eof or $csv->error_diag() ;
close $in or croak "Cannot close $file" ;
say scalar (keys %data), " rows from $file" ;
say scalar (keys %overwritten_data), " rejected from $file" ;
say Dumper (\%data,\%overwritten_data) ;
exit ;
############
# produces #
############
0 rows from city_data.csv
6 rejected from city_data.csv
$VAR1 = {};
$VAR2 = {
          'London' => {
                        'Status' => 'Yes',
                        'Number' => '2000',
                        'Country' => 'UK',
                        'Comments' => 'It\'s cold here',
                        'City' => 'London'
                      },
          'Los Angeles' => {
                             'Status' => 'No',
                             'Number' => '2000',
                             'Country' => 'USA',
                             'Comments' => 'It\'s hot here',
                             'City' => 'Los Angeles'
                           },
          'Munich' => {
                        'Status' => 'No',
                        'Number' => '3000',
                        'Comments' => 'It\'s lovely here',
                        'Country' => 'Germany',
                        'City' => 'Munich'
                      },
          'Glasgow' => {
                         'City' => 'Glasgow',
                         'Country' => 'UK',
                         'Comments' => 'It\'s cold here too',
                         'Number' => '500',
                         'Status' => 'Yes'
                       },
          'Madrid' => {
                        'Number' => '150',
                        'Status' => 'No',
                        'City' => 'Madrid',
                        'Comments' => "He said \x{201c}It's so lovely here and t
he food is good\x{201d}",
                        'Country' => 'Spain'
                      },
          'Paris' => {
                       'Country' => 'France',
                       'Comments' => "\x{201c}I think it is nice here\x{201d}",
                       'City' => 'Paris',
                       'Status' => 'No',
                       'Number' => '200'
                     }
        };
