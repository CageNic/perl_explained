#################################
# perl text csv examined part16 #
#################################

=pod

******************************************************
*the role of getline, $csv->column_names, getline_hr *
******************************************************

# how 'getline' can be used to effect

=cut

#!/usr/bin/perl
use strict ;
use warnings ;
use Data::Dumper ;
use Text::CSV_XS ;
use feature 'say' ;

# 'getline' acts much like $_ or a declared variable name does when reading a file without using the TEXT::CSV or other module
# it takes a line from the file
# if called before the while loop - it would take the top line
# if called within the while loop - it takes all lines one-by-one

# when called before the while loop in a csv file - ideally this would be the header row
# and so when it is then called within the while loop, the first row has already been shifted off and assigned to a variable

####################################################
# the header row is an array or an array reference #
# how 'getline' is treated to achieve this         #
####################################################

###########################
# grabbing it as an array #
###########################

# header_row_test.csv
################################################          
# ID,name,address,tel,option                   #
# 1,bob,"12, crinkle avenue",0208-765-7656,yes #
# 2,rita,"12, hopper avenue",444-788-7896,no   #
# 3,sue,14 bedford falls,,yes                  #
# 4,steve,twin peaks,09213 777 888,no          #
# 1,bob,"12, crinkle avenue",0208-765-7656,yes #
# 3,sue,14 bedford falls,,yes                  #
################################################

#===========================================#
# grab the header row before the while loop #
#===========================================#
#========================================================#
# assigning $csv->getline to an array or array reference #
#========================================================#
my $file = 'header_row_test.csv' ;
my $csv = Text::CSV_XS->new({binary => 1, decode_utf8 => 1, sep_char => ',', auto_diag => 1}) ;
open(my $fh,'<:encoding(utf8)',$file) or die "no such file $file - $!" ;

my @header = @{ $csv->getline($fh) } ;

say join (',',@header) ;

#########
# or... #
#########

my $header_row = $csv->getline($fh) ;

say join ( ' ',@{$header_row} ) ;

############
# produces #
############
# ID name address tel option

# @header or ${@header_row} is then assigned to $csv->column_names and used with $csv->getline_hr
# in the while loop

$csv->column_names($header_row) ;
while (my $lines = $csv->getline_hr($fh)) {
	chomp $lines ;
	say "$lines->{ID}\t$lines->{name}" ;
	}
close $fh ;

#============================================================#
# not assigning $csv->getline to an array or array reference #
#============================================================#
# using $csv->column_names directly on $csv->getline

$csv->column_names($csv->getline($fh)) ;
while (my $lines = $csv->getline_hr($fh)) {
	chomp $lines ;
	say "$lines->{ID}\t$lines->{name}" ;
	}
close $fh ;
