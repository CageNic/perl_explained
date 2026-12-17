##################################
# perl text csv examined part 12 #
##################################

#######################################
# using Tie::Handle::CSV module part3 #
#######################################

###########################################
# creating a slice - hash keys from array #
###########################################

###############################################################
# the slice can be used to 1) select the header rows required #
#                          2) used in the print statement     #
# see the EASY way for this...not LONG HARD VERSION           #
###############################################################

######################################################################################################
# RID,Q10,Q28,Q42,Q50,Q100,Q401                                                                      #
# 1,x,"'My opinion is this...when he says “No Brexit”, he means 'No Brexit', and that is that'",♥,,, #
# 2,x,blah,x,,,                                                                                      #
# 3,x,foo,x,,,                                                                                       #
# 4,x,bar,x,,,                                                                                       #
# 5,x,baz,x,,,                                                                                       #
# 6,x,this is a comment,x,,,                                                                         #
# 7,x,comment,x,,,                                                                                   #
# 8,x,another comment,x,,,                                                                           #
# 9,x,fun,x,,,                                                                                       #
# 10,x,sun,x,,,                                                                                      #
# 1,x,"'My opinion is this...when he says “No Brexit”, he means 'No Brexit', and that is that'",,,,  #
# 2,x,blah,,,,                                                                                       #
# 3,x,foo,,,,                                                                                        #
######################################################################################################

#**********************************************************#
# THE LONG HARD VERSION  - using the $csv->header function #
#**********************************************************#

#!/usr/bin/perl
use strict ;
use warnings ;
use Tie::Handle::CSV ;
use Data::Dumper ;
use feature 'say' ;


open (my $out,'>:encoding(utf8)','outfile.csv') ;

my $csv = Text::CSV_XS->new({sep_char => ',',binary => 1, decode_utf8 => 1}) ;
my $csv_fh = Tie::Handle::CSV->new(file => 'test.csv' ,
								     binary => 1 ,
								     header => 1 ,
								     csv_parser => $csv
								   ) ;	

###################################################
# $header / $csv_fh->header is an array reference #
###################################################
								   
my $header = $csv_fh->header ;								   						
say join ( ' ' , @{$header} ) ;
say Dumper ($header) ;

############
# produces #
############
# RID Q10 Q28 Q42 Q50 Q100 Q401
# $VAR1 = bless( [
#                 'RID',
#                 'Q10',
#                 'Q28',
#                 'Q42',
#                 'Q50',
#                 'Q100',
#                 'Q401'
#               ], 'Tie::Handle::CSV::Array' );

# so we can create a slice from $header of the required columns

# assume we only require RID Q10 Q42

# these are currently indexes in an array... 0,1,3
# and we can't get to them as we would like - hash keys

#################################################
# so we create a hash slice from the header row #
#################################################

# this is purely to get the column names as keys
# it will include all column names by using this syntax...
# (0..$#header_row)
# the alternative would be to specify the array index of the required column name
# (0,1,3)
# but we are avoiding using array indexes - if there were many columns
# it would be difficult

###########################################################################
# first de-reference the array reference - $header (the array header row) #
###########################################################################

my @header_row ;
@header_row = @{$header} ;

#=======#
# slice #
#=======#

my %hash ;
@hash{@header_row} = (0..$#header_row) ;

###########
# test it #
###########

say join ( ' ' , keys %hash ) ;
say Dumper (\%hash) ;
############
# produces #
############
# Q401 Q50 Q100 Q28 Q42 RID Q10
# $VAR1 = {
#          'Q401' => 6,
#          'Q50' => 4,
#          'Q100' => 5,
#          'Q28' => 2,
#          'Q42' => 3,
#          'RID' => 0,
#          'Q10' => 1
#        };

##############################################
# note that the values are the array indexes #
##############################################

# these will become superfluous to requirements

#*****************************************************************************************#
# BUT NOTE THAT USING THE KEYS AS HEADER IS USELESS - AS A HASH IS NEVER PRINTED IN ORDER #
#*****************************************************************************************#

# So...

#================================================#
# THE EASY WAY - NOT USING $csv->header function #
#================================================#

#*****************************************************************#
# simply create a hash slice - containing the column names needed #
#*****************************************************************#

# this acts as both the header and used in the while loop
my @needed = qw(RID Q10 Q42) ;

#######################################################
# localize the header and while loop to tab separator #
#######################################################
{
	local $, = "\t" ;

say @needed; # print the header

while (my $csv_line = <$csv_fh>) {
	
	         # print the data
	         # binmode STDOUT to print to screen
	         # binmode $outfile handle (as per perl text csv examined part9
	         # to print to file
	         # and avoid wide character errors
	         
	binmode STDOUT , "encoding(utf8)" ;
	
	say( @{$csv_line}{@needed} )    ;
}	
close $csv_fh ;


}
# close the localize
exit ;
############
# produces #
############
RID	Q10	Q42
1	x	♥
2	x	x
3	x	x
4	x	x
5	x	x
6	x	x
7	x	x
8	x	x
9	x	x
10	x	x
1	x	
2	x	
3	x	



