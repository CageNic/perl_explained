##################################
# perl text csv examined part 28 #
##################################

##################################################################################
# using join in the while loop to use 2 columns (key names) as the main hash key #
##################################################################################

###################################################
# translate a csv file into a perl data structure #
###################################################

##################
# hash of hashes #
##################

# notice there is only 1 USA-Los Angeles
# no duplicate keys in hash / hash of hashes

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

my %hash ;
while ( my $hash_ref = $csv->getline_hr($in) ) {
	my $key = join ( '-' , $hash_ref->{Country} , $hash_ref->{City} ) ;
	$hash{$key} = $hash_ref ;
}
$csv->eof or $csv->error_diag() ;
close $in or croak "Cannot close $file" ;
say Dumper (\%hash) ;
exit ;
############
# produces #
############
$VAR1 = {
          'France-Paris' => {
                              'Comments' => "\x{201c}I think it is nice here\x{2
                                              01d}",
                              'City' => 'Paris',
                              'Number' => '200',
                              'Country' => 'France',
                              'Status' => 'No'
                            },
          'UK-Glasgow' => {
                            'Status' => 'Yes',
                            'Country' => 'UK',
                            'Number' => '500',
                            'City' => 'Glasgow',
                            'Comments' => 'It\'s cold here too'
                          },
          'USA-Los Angeles' => {
                                 'Status' => 'No',
                                 'Country' => 'USA',
                                 'Number' => '2000',
                                 'City' => 'Los Angeles',
                                 'Comments' => 'It\'s hot here'
                               },
          'Spain-Madrid' => {
                              'Status' => 'No',
                              'Comments' => "He said \x{201c}It's so lovely here
                                             and the food is good\x{201d}",
                              'City' => 'Madrid',
                              'Number' => '150',
                              'Country' => 'Spain'
                            },
          'UK-London' => {
                           'Comments' => 'It\'s cold here',
                           'Number' => '2000',
                           'City' => 'London',
                           'Country' => 'UK',
                           'Status' => 'Yes'
                         },
          'Germany-Munich' => {
                                'Status' => 'No',
                                'Country' => 'Germany',
                                'Comments' => 'It\'s lovely here',
                                'City' => 'Munich',
                                'Number' => '3000'
                              }
        };
