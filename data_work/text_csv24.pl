##################################
# perl text csv examined part 25 #
##################################

###################################################
# translate a csv file into a perl data structure #
###################################################

###########################
# hash of array of hashes #
###########################

#############################################
# getting it correct with $hash_ref->{City} #
#############################################

# as per part 24 - identify duplicates
# using an alternative method

##############
# getline_hr #
##############

# so that column names are the keys of the hash

###########################
# hash of array of hashes #
###########################

# what to do with duplicates
# assuming USA Los Angeles is a duplicates

# using similar method to data munging exercise2
# 2_cd_script.pl 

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
my @array ;
my $hash_ref ;
while ( $hash_ref = $csv->getline_hr($in) ) {

        # this is ok just to print
	say $hash_ref->{City} ;

        # create hash of array of hashes
	# each city the array held in the outer hash
	# that holds the inner hash

	push ( @{ $hash{$hash_ref->{City}}} , $hash_ref ) ;
}
$csv->eof or $csv->error_diag() ;
close $in or croak "Cannot close $file" ;
say Dumper (\%hash) ;
say "" ;

foreach my $array_key (keys %hash) {
	my $city_count = scalar @{$hash{$array_key}} ;
	say "$array_key has a count of $city_count" ; 
	}
exit ;
############
# produces #
############
Los Angeles
London
Glasgow
Munich
Madrid
Paris
Los Angeles

$VAR1 = {
          'Glasgow' => [
                         {
                           'City' => 'Glasgow',
                           'Comments' => 'It\'s cold here too',
                           'Country' => 'UK',
                           'Status' => 'Yes',
                           'Number' => '500'
                         }
                       ],
          'Madrid' => [
                        {
                          'City' => 'Madrid',
                          'Comments' => "He said \x{201c}It's so lovely here and the food is good\x{201d}",
                          'Status' => 'No',
                          'Country' => 'Spain',
                          'Number' => '150'
                        }
                      ],
          'Munich' => [
                        {
                          'Comments' => 'It\'s lovely here',
                          'City' => 'Munich',
                          'Number' => '3000',
                          'Status' => 'No',
                          'Country' => 'Germany'
                        }
                      ],
          'Paris' => [
                       {
                         'Country' => 'France',
                         'Status' => 'No',
                         'Number' => '200',
                         'City' => 'Paris',
                         'Comments' => "\x{201c}I think it is nice here\x{201d}"
                       }
                     ],
          'Los Angeles' => [
                             {
                               'Status' => 'Yes',
                               'Country' => 'USA',
                               'Number' => '1000',
                               'City' => 'Los Angeles',
                               'Comments' => 'It\'s hot here'
                             },
                             {
                               'Number' => '2000',
                               'Country' => 'USA',
                               'Status' => 'No',
                               'Comments' => 'It\'s hot here',
                               'City' => 'Los Angeles'
                             }
                           ],
          'London' => [
                        {
                          'City' => 'London',
                          'Comments' => 'It\'s cold here',
                          'Status' => 'Yes',
                          'Country' => 'UK',
                          'Number' => '2000'
                        }
                      ]
        };


Glasgow has a count of 1
Madrid has a count of 1
Munich has a count of 1
Paris has a count of 1
Los Angeles has a count of 2
London has a count of 1
