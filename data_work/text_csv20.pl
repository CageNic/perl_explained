##################################
# perl text csv examined part 21 #
##################################

#######################################################
# perl hash of hashes and array of hashes from a file #
#######################################################

###########################################
# and...hash of array of hashes from file #
###########################################

######################################################
# 2 different data structures from the same csv file #
# using the same script to produce them              #
######################################################

############################################################
# using map in the while loop to create the hash of hashes #
############################################################

#####################################################################
# using map in the while loop to create the hash of array of hashes #
#####################################################################

# notice on testing the inner hash in the while loop - all keys are present
# including duplicate ones
# once the hash (hash of hashes) is printed with Dumper outside the while loop
# duplicate keys are omitted

# array of hashes incorporates everything
# hash of array of hashes incorporates everything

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
my %outer ;
while ( my $inner_hash_ref = $csv->getline_hr($fh) ) {
	
	say Dumper ($inner_hash_ref) ;
	##################################################################
	# test the inner hash ref with Data Dumper inside the while loop #
	##################################################################
	$VAR1 = {
          'name' => 'bob',
          'address' => '12, crinkle avenue',
          'tel' => '0208-765-7656',
          'ID' => '1',
          'option' => 'yes'
        };

$VAR1 = {
          'option' => 'no',
          'ID' => '2',
          'name' => 'rita',
          'tel' => '444-788-7896',
          'address' => '12, hopper avenue'
        };

$VAR1 = {
          'option' => 'yes',
          'ID' => '3',
          'tel' => '',
          'address' => '14 bedford falls',
          'name' => 'sue'
        };

$VAR1 = {
          'option' => 'no',
          'name' => 'steve',
          'tel' => '09213 777 888',
          'address' => 'twin peaks',
          'ID' => '4'
        };

$VAR1 = {
          'option' => 'yes',
          'ID' => '1',
          'address' => '12, crinkle avenue',
          'tel' => '0208-765-7656',
          'name' => 'bob'
        };

$VAR1 = {
          'option' => 'yes',
          'ID' => '3',
          'name' => 'sue',
          'address' => '14 bedford falls',
          'tel' => ''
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
	 
	 ################################################
	 # create the hash of array of hashes using map #
	 ################################################
	
	 push ( @{$outer{$inner_hash_ref->{ID}}} , { map {$_ => $inner_hash_ref->{$_} } keys %{$inner_hash_ref} } ) ;
}
close $fh ;
$csv->eof or $csv->error_diag() ;
say Dumper (\%hash,\@array,\%outer) ;
exit ;
############
# produces #
##################
# hash of hashes #
##################
$VAR1 = {
          '2' => {
                   'option' => 'no',
                   'ID' => '2',
                   'name' => 'rita',
                   'address' => '12, hopper avenue',
                   'tel' => '444-788-7896'
                 },
          '3' => {
                   'ID' => '3',
                   'name' => 'sue',
                   'tel' => '',
                   'address' => '14 bedford falls',
                   'option' => 'yes'
                 },
          '1' => {
                   'option' => 'yes',
                   'ID' => '1',
                   'name' => 'bob',
                   'tel' => '0208-765-7656',
                   'address' => '12, crinkle avenue'
                 },
          '4' => {
                   'tel' => '09213 777 888',
                   'address' => 'twin peaks',
                   'name' => 'steve',
                   'ID' => '4',
                   'option' => 'no'
                 }
        };
###################
# array of hashes #
###################
$VAR2 = [
          {
            'name' => 'bob',
            'address' => '12, crinkle avenue',
            'tel' => '0208-765-7656',
            'ID' => '1',
            'option' => 'yes'
          },
          {
            'option' => 'no',
            'ID' => '2',
            'name' => 'rita',
            'tel' => '444-788-7896',
            'address' => '12, hopper avenue'
          },
          {
            'option' => 'yes',
            'ID' => '3',
            'tel' => '',
            'address' => '14 bedford falls',
            'name' => 'sue'
          },
          {
            'option' => 'no',
            'name' => 'steve',
            'tel' => '09213 777 888',
            'address' => 'twin peaks',
            'ID' => '4'
          },
          {
            'option' => 'yes',
            'ID' => '1',
            'address' => '12, crinkle avenue',
            'tel' => '0208-765-7656',
            'name' => 'bob'
          },
          {
            'option' => 'yes',
            'ID' => '3',
            'name' => 'sue',
            'address' => '14 bedford falls',
            'tel' => ''
          }
        ];
###########################
# hash of array of hashes #
###########################
$VAR3 = {
          '1' => [
                   {
                     'option' => 'yes',
                     'ID' => '1',
                     'tel' => '0208-765-7656',
                     'address' => '12, crinkle avenue',
                     'name' => 'bob'
                   },
                   {
                     'option' => 'yes',
                     'ID' => '1',
                     'tel' => '0208-765-7656',
                     'address' => '12, crinkle avenue',
                     'name' => 'bob'
                   }
                 ],
          '3' => [
                   {
                     'option' => 'yes',
                     'name' => 'sue',
                     'tel' => '',
                     'address' => '14 bedford falls',
                     'ID' => '3'
                   },
                   {
                     'ID' => '3',
                     'tel' => '',
                     'address' => '14 bedford falls',
                     'name' => 'sue',
                     'option' => 'yes'
                   }
                 ],
          '4' => [
                   {
                     'option' => 'no',
                     'ID' => '4',
                     'address' => 'twin peaks',
                     'tel' => '09213 777 888',
                     'name' => 'steve'
                   }
                 ],
          '2' => [
                   {
                     'tel' => '444-788-7896',
                     'address' => '12, hopper avenue',
                     'name' => 'rita',
                     'ID' => '2',
                     'option' => 'no'
                   }
                 ]
        };




