################################
# perl text csv examined part9 #
################################

##########################################
# incorporating an array reference slice #
##########################################

# if condition on 1st column
# print entire array reference if condition is met

#!/usr/bin/perl
use strict ;
use warnings ;
use Text::CSV ;
use Data::Dumper ;

my $required_columns_array_ref_slice ;
my $csv = Text::CSV->new (
                          {
                           binary => 1     ,
                           sep_char => ',' ,
                           eol => "\n"       ,            
                          }
                          ) ;

open (my $fh,'<:encoding(utf8)','andy_out.csv')      ;
open (my $out,'>','andy_out_out.csv') ;

while (my $array = $csv->getline($fh)) {
	
	# binmode - get rid of wide character errors
	binmode $out, ":encoding(utf8)" ;
	
	# create array reference slice
	# don't need 3rd column
	
    my @slice = @{$array}[0,1]  ; 
    $required_columns_array_ref_slice = \@slice  ; 
    if($required_columns_array_ref_slice->[0] =~ m/502/g) {
		$csv->print($out, $required_columns_array_ref_slice) ;
		}    
}
close $fh  ;
close $out ;
print Dumper ($required_columns_array_ref_slice) ;
exit ;
