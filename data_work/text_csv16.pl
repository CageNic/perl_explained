##################################
# perl text csv examined part 17 #
##################################

# hash of hashes

####################################################################
# not using getline, $csv->column_names, $fetchrow, $fetchrow_hr   #
# but just $csv->fields to create a hash of hashes from a csv file #
####################################################################

# note that hash of hashes does not produce duplicate keys as an array of hashes does
# the second ID key of 1 and 3 has not been reproduced in the Dumper output

#!/usr/bin/perl
use strict ;
use warnings ;
use Text::CSV_XS ;
use Data::Dumper ;
use feature 'say' ;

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

#########################
# create the outer hash #
#########################
my %outer_hash ;

#####################################################
# grab the first line of the file - i.e. header row #
#####################################################

my $header = <$fh> ;
chomp $header ;

say $header ; # test it

# $header is a string
# use $csv->parse on it - which is effectively the split function

$csv->parse($header) ;

# then assign the split columns of $header to an array with $csv-fields

my @column_header = $csv->fields ;

say join (' ',@column_header) ; # test it

########################
# start the while loop #
########################

while (my $lines = <$fh>) {
	chomp $lines ;
	
      ############################################
      # assign the split columns to an array     #
      # this is for all lines except header row  #
      # which was assigned before the while loop #  
      ############################################

      $csv->parse($lines) ;
      my @data_fields = $csv->fields ;
      
      ##################################################
      # use a hash slice to create the hash inner hash #
      ##################################################
      my %hash ; 
      @hash{@column_header} = @data_fields ;
      $outer_hash{$hash{ID}} = \%hash ;
     
}
close $fh ;
say Dumper (\%outer_hash) ;
exit ;
############
# produces #
############
$VAR1 = {
          '4' => {
                   'name' => 'steve',
                   'ID' => '4',
                   'address' => 'twin peaks',
                   'option' => 'no',
                   'tel' => '09213 777 888'
                 },
          '3' => {
                   'option' => 'yes',
                   'tel' => '',
                   'address' => '14 bedford falls',
                   'name' => 'sue',
                   'ID' => '3'
                 },
          '2' => {
                   'option' => 'no',
                   'tel' => '444-788-7896',
                   'address' => '12, hopper avenue',
                   'name' => 'rita',
                   'ID' => '2'
                 },
          '1' => {
                   'ID' => '1',
                   'name' => 'bob',
                   'address' => '12, crinkle avenue',
                   'option' => 'yes',
                   'tel' => '0208-765-7656'
                 }
        };
