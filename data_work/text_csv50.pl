##################################
# perl text csv examined part 51 #
##################################

#########################
# 2 methods to print... #
# $csv->print           #
# $csv->print_hr        #
#########################

###########################
# csv file with no header #
# create headers          #
# input as csv            #
# output as tab delimited #
###########################

# $hr is a hash reference
# Dumper identifies this

# cat columns_no_headers.csv
# data1,name1,record1
# data2,name2,record2
# data3,name3,record3
# data4,name4,record4

#!/usr/bin/perl
use strict ;
use warnings ;
use Text::CSV ;
use Data::Dumper ;

# create the infile
my $csv = Text::CSV->new({binary => 1, sep_char => ','}) ;
my $infile  = 'columns_no_headers.csv' ;

# create the outfile
my $tsv = Text::CSV->new({binary => 1, sep_char => "\t", eol => "\n"}) ;
my $outfile = 'columns_no_headers_out.txt' ;

# create the header
my @invented_headers = ('DATA','NAME','RECORD') ;

# use column names in order to use getline_hr
$csv->column_names(@invented_headers) ;
$tsv->column_names(@invented_headers) ;

open (my $in,'<',$infile) ;
open (my $out,'>',$outfile) ;

####################
# print the header #
####################

$tsv->print ($out,\@invented_headers) ;

while (my $hr = $csv->getline_hr($in)) {
	chomp $hr ;
	
	####################################
	# identify $hr as a hash reference #
	####################################
	print Dumper ($hr) , "\n" ;
	
	####################################################################
	# method 1 print the hash reference with the long syntax using map #
	####################################################################
	$tsv->print ( $out, [ map { $hr->{$_} } @invented_headers ] ) ;
	
	####################################################################
	# method 2 print the hash reference with the short syntax print_hr #
	####################################################################
	$tsv->print_hr($out,$hr) ;
}
close $out ;
close $in ;
############
# produces #
############ 
# $VAR1 = {
#          'DATA' => 'data1',
#          'RECORD' => 'record1',
#          'NAME' => 'name1'
#        };

# $VAR1 = {
#          'RECORD' => 'record2',
#          'DATA' => 'data2',
#          'NAME' => 'name2'
#        };

# $VAR1 = {
#          'NAME' => 'name3',
#          'DATA' => 'data3',
#         'RECORD' => 'record3'
#        };

# $VAR1 = {
#          'NAME' => 'name4',
#          'DATA' => 'data4',
#          'RECORD' => 'record4'
#        };

#  DATA	    NAME	RECORD
#  data1	name1	record1
#  data2	name2	record2
#  data3	name3	record3
#  data4	name4	record4
