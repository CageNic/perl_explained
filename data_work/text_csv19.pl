##################################
# perl text csv examined part 20 #
##################################

#######################################################
# perl hash of hashes and array of hashes from a file #
#######################################################

######################################################
# 2 different data structures from the same csv file #
# using the same script to produce them              #
######################################################

############################################################
# using map in the while loop to create the hash of hashes #
############################################################

# notice on testing the inner hash in the while loop - all keys are present
# including duplicate ones
# once the hash (hash of hashes) is printed with Dumper outside the while loop
# duplicate keys are omitted

# array of hashes incorporates everything

#!/usr/bin/perl
use strict ;
use warnings ;
use Text::CSV_XS ;
use Data::Dumper ;
use feature 'say' ;
use Carp ;

# header_row_test.csv
# ID,name,address,tel,option
# 1,bob,"12, crinkle avenue",0208-765-7656,yes
# 2,rita,"12, hopper avenue",444-788-7896,no
# 3,sue,14 bedford falls,,yes
# 4,steve,twin peaks,09213 777 888,no
# 1,bob,"12, crinkle avenue",0208-765-7656,yes
# 3,sue,14 bedford falls,,yes

my $filename = 'header_row_test.csv' ;
open (my $fh,'<',$filename) or die $! ;
my $csv = Text::CSV_XS->new({auto_diag => 1, sep_char => ',', decode_utf8 => 1, binary => 1}) ;
croak if Text::CSV_XS->error_diag() ;

my $header_array_ref = $csv->getline($fh) ;
$csv->column_names( @{$header_array_ref} ) ;

#############################
# create the hash of hashes #
#############################
my %hash ;
my @array ;
my @array_2 ;
while ( my $inner_hash_ref = $csv->getline_hr($fh) ) {
	
	##################################################################
	# test the inner hash ref with Data Dumper inside the while loop #
	##################################################################
	
	say Dumper ($inner_hash_ref) ;
	
$VAR1 = {
          'address' => '12, crinkle avenue',
          'tel' => '0208-765-7656',
          'option' => 'yes',
          'ID' => '1',
          'name' => 'bob'
        };
$VAR1 = {
          'ID' => '2',
          'name' => 'rita',
          'tel' => '444-788-7896',
          'option' => 'no',
          'address' => '12, hopper avenue'
        };
$VAR1 = {
          'tel' => '',
          'option' => 'yes',
          'ID' => '3',
          'name' => 'sue',
          'address' => '14 bedford falls'
        };
$VAR1 = {
          'address' => 'twin peaks',
          'tel' => '09213 777 888',
          'option' => 'no',
          'ID' => '4',
          'name' => 'steve'
        };
$VAR1 = {
          'option' => 'yes',
          'tel' => '0208-765-7656',
          'name' => 'bob',
          'ID' => '1',
          'address' => '12, crinkle avenue'
        };
$VAR1 = {
          'name' => 'sue',
          'ID' => '3',
          'option' => 'yes',
          'tel' => '',
          'address' => '14 bedford falls'
        };
    #########################################################################
    # create the hash of hashes using map                                   #
    # same results as previous methods of in other Text::CSV exammined docs #
    #########################################################################

	$hash{$inner_hash_ref->{'ID'}} = { map {$_ => $inner_hash_ref->{$_} } keys %{$inner_hash_ref} } ;
	
	##############################
	# create the array of hashes #
	##############################
	
	push (@array,$inner_hash_ref) ;	
}
close $fh ;
$csv->eof or $csv->error_diag() ;
say Dumper (\%hash,\@array,\@array_2) ;
exit ;
############
# produces #
############
$VAR1 = {
          '2' => {
                   'address' => '12, hopper avenue',
                   'option' => 'no',
                   'tel' => '444-788-7896',
                   'name' => 'rita',
                   'ID' => '2'
                 },
          '4' => {
                   'address' => 'twin peaks',
                   'name' => 'steve',
                   'ID' => '4',
                   'option' => 'no',
                   'tel' => '09213 777 888'
                 },
          '3' => {
                   'address' => '14 bedford falls',
                   'option' => 'yes',
                   'tel' => '',
                   'name' => 'sue',
                   'ID' => '3'
                 },
          '1' => {
                   'address' => '12, crinkle avenue',
                   'tel' => '0208-765-7656',
                   'option' => 'yes',
                   'ID' => '1',
                   'name' => 'bob'
                 }
        };
$VAR2 = [
          {
            'address' => '12, crinkle avenue',
            'tel' => '0208-765-7656',
            'option' => 'yes',
            'ID' => '1',
            'name' => 'bob'
          },
          {
            'ID' => '2',
            'name' => 'rita',
            'tel' => '444-788-7896',
            'option' => 'no',
            'address' => '12, hopper avenue'
          },
          {
            'tel' => '',
            'option' => 'yes',
            'ID' => '3',
            'name' => 'sue',
            'address' => '14 bedford falls'
          },
          {
            'address' => 'twin peaks',
            'tel' => '09213 777 888',
            'option' => 'no',
            'ID' => '4',
            'name' => 'steve'
          },
          {
            'option' => 'yes',
            'tel' => '0208-765-7656',
            'name' => 'bob',
            'ID' => '1',
            'address' => '12, crinkle avenue'
          },
          {
            'name' => 'sue',
            'ID' => '3',
            'option' => 'yes',
            'tel' => '',
            'address' => '14 bedford falls'
          }
        ];

