##################################
# perl text csv examined part 19 #
##################################

###################################
# perl hash of hashes from a file #
###################################

############################################################
# using map in the while loop to create the hash of hashes #
############################################################

# notice on testing the inner hash in the while loop - all keys are present
# including duplicate ones
# once the hash (hash of hashes) is printed with Dumper outside the while loop
# duplicate keys are omitted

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
while ( my $inner_hash_ref = $csv->getline_hr($fh) ) {
	
	###########################
	# test the inner hash ref #
	###########################
	
	say "$inner_hash_ref->{ID}\t$inner_hash_ref->{name}" ;
	
	######################################################
	# 1	bob
    # 2	rita
    # 3	sue
    # 4	steve
    # 1	bob
    # 3	sue
    #########################################################################
    # create the hash of hashes using map                                   #
    # same results as previous methods of in other Text::CSV exammined docs #
    #########################################################################

	$hash{$inner_hash_ref->{'ID'}} = { map {$_ => $inner_hash_ref->{$_} } keys %{$inner_hash_ref} } ;
}
close $fh ;
$csv->eof or $csv->error_diag() ;
say Dumper (\%hash) ;
exit ;
############
# produces #
############
$VAR1 = {
          '1' => {
                   'address' => '12, crinkle avenue',
                   'tel' => '0208-765-7656',
                   'option' => 'yes',
                   'ID' => '1',
                   'name' => 'bob'
                 },
          '4' => {
                   'name' => 'steve',
                   'ID' => '4',
                   'address' => 'twin peaks',
                   'tel' => '09213 777 888',
                   'option' => 'no'
                 },
          '3' => {
                   'address' => '14 bedford falls',
                   'tel' => '',
                   'option' => 'yes',
                   'ID' => '3',
                   'name' => 'sue'
                 },
          '2' => {
                   'name' => 'rita',
                   'ID' => '2',
                   'address' => '12, hopper avenue',
                   'tel' => '444-788-7896',
                   'option' => 'no'
                 }
        };
