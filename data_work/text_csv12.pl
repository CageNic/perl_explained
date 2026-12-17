##################################
# perl text csv examined part 13 #
##################################

#######################################
# using Tie::Handle::CSV module part4 #
#######################################

###########################################
# creating a slice - hash keys from array #
###########################################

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

#!/usr/bin/perl
use strict ;
use warnings ;
use Tie::Handle::CSV ;
use Data::Dumper ;
use feature 'say' ;

my $csv = Text::CSV_XS->new({sep_char => ',',binary => 1, decode_utf8 => 1}) ;
my $csv_fh = Tie::Handle::CSV->new(file => 'test.csv' ,
								     binary => 1 ,
								     header => 1 ,
								     csv_parser => $csv
								   ) ;							   
my $array = $csv_fh->header ;
say Dumper ($array) ;
############
# produces #
############
$VAR1 = bless( [
                 'RID',
                 'Q10',
                 'Q28',
                 'Q42',
                 'Q50',
                 'Q100',
                 'Q401'
               ], 'Tie::Handle::CSV::Array' );

say $array ; # auto converts to csv header string
              # prints header
############
# produces # 
############             
RID,Q10,Q28,Q42,Q50,Q100,Q401          

my @required = qw(RID Q10 Q42 Q100) ;
	
{
	local $, = ',' ;
	
say @required
############
# produces #
############
RID,Q10,Q42,Q100


while (my $csv_line = <$csv_fh>) {
	binmode STDOUT , ":encoding(utf8)" ; 
	say  @{$csv_line}{@required} ;
	}
	
}
exit ;
############
# produces #
############
1,x,♥,
2,x,x,
3,x,x,
4,x,x,
5,x,x,
6,x,x,
7,x,x,
8,x,x,
9,x,x,
10,x,x,
1,x,,
2,x,,
3,x,,
								   

