##################################
# perl text csv examined part 27 #
##################################

###############################################################################
# advanced use of map in the while loop to create the hash of array of hashes #
###############################################################################

##########################################################################
# advanced use of map with specified keys of the hash of array of hashes #
# Data Dumper in a foreach loop with if condition                        #
##########################################################################

###################################################
# translate a csv file into a perl data structure #
###################################################

###########################
# hash of array of hashes #
###########################

# as per part 26 - identify duplicates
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
# idea of this exercise from page 16 of Text::CSV Guardian Big Data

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
	push ( @{ $hash{$hash_ref->{City}}} , { map {$_ => $hash_ref->{$_} }  keys %{$hash_ref} } ) ;
}
$csv->eof or $csv->error_diag() ;
close $in or croak "Cannot close $file" ;
say Dumper (\%hash) ;
say "" ;

# foreach my $array_key (keys %hash) {
#	my $city_count = scalar @{$hash{$array_key}} ;
#	# say "$array_key has a count of $city_count"  ; 
#	foreach my $hash_key ( @{$hash{$array_key}} ) {
#		say Dumper { map {  $_ => $hash_key->{$_} } ('Country','City','Comments') } 
#		if $city_count > 1 ;
#		}
#	}
exit ;
############
# produces #
############
$VAR1 = {
          'Munich' => [
                        {
                          'Status' => 'No',
                          'Country' => 'Germany',
                          'Comments' => 'It\'s lovely here',
                          'City' => 'Munich',
                          'Number' => '3000'
                        }
                      ],
          'USA' => [
                     {
                       'Status' => 'Yes',
                       'Country' => 'USA',
                       'Comments' => 'Country and City are the same; ignore',
                       'City' => 'USA',
                       'Number' => '2000'
                     }
                   ],
          'Glasgow' => [
                         {
                           'City' => 'Glasgow',
                           'Number' => '500',
                           'Country' => 'UK',
                           'Status' => 'Yes',
                           'Comments' => 'It\'s cold here too'
                         }
                       ],
          'Paris' => [
                       {
                         'Status' => 'No',
                         'Country' => 'France',
                         'Comments' => "\x{201c}I think it is nice here\x{201d}",
                         'City' => 'Paris',
                         'Number' => '200'
                       }
                     ],
          'Los Angeles' => [
                             {
                               'Status' => 'Yes',
                               'Country' => 'USA',
                               'Comments' => 'It\'s hot here',
                               'City' => 'Los Angeles',
                               'Number' => '1000'
                             },
                             {
                               'City' => 'Los Angeles',
                               'Number' => '2000',
                               'Status' => 'No',
                               'Country' => 'USA',
                               'Comments' => 'It\'s hot here'
                             }
                           ],
          'London' => [
                        {
                          'City' => 'London',
                          'Number' => '2000',
                          'Status' => 'Yes',
                          'Country' => 'UK',
                          'Comments' => 'It\'s cold here'
                        }
                      ],
          'Madrid' => [
                        {
                          'Country' => 'Spain',
                          'Status' => 'No',
                          'Comments' => "He said \x{201c}It's so lovely here and the food is good\x{201d}",
                          'City' => 'Madrid',
                          'Number' => '150'
                        }
                      ]
        };
