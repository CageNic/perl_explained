##################################
# perl text csv examined part 10 #
##################################

#######################################
# using Tie::Handle::CSV module part1 #
#######################################

# Tie::Handle::CSV works with Text::CSV_XS
# can use Text::CSV_XS features
# no need to 'use Text::CSV_XS'
# we can use Text::CSV to utilize; sep_char => , binary => , decode_utf8 => etc.
# and assign it to an object...$csv

# Tie::Handle::CSV gives greater flexibility in creating an array of hashes from a csv file#
# can create a clearly defined header row
# this header row can be an array of hashes slice
# which can also be used in the print statement
# effectively choosing which columns to select...if not requiring all of them

# header names are the hash keys
# notice we can mix the order in the output 

###################################################################
# example 1 - headerless output - from a csv file with header row #
###################################################################

# ID,Name,Address,Age,Gender,Nationality,Tel
# 1,Dave,14 Hopper Ave,22,m,American,1923
# 2,Mike,20 Crinkle Road,32,m,British,222
# 3,Jane,2 Chain Close,42,f,Canadian,333
# 4,Sarah,4 Penrose Place,44,f,Irish,444

# print specific columns

#!/usr/bin/perl
use strict ;
use warnings ;
use Carp ;
use feature 'say' ;
use Tie::Handle::CSV ;

my $outfile = 'basic.csv' ;
 
my $csv    = Text::CSV_XS->new(sep_char => ',' , binary => 1, decode_utf8 => 1) ;
my $csv_fh = Tie::Handle::CSV->new(
                                   file   => 'Header_Row_Tie_Handle.csv' ,
                                   binary => 1 ,
                                   header => 1 ,
                                   csv_parser => $csv
                                  ) ;
say $csv_fh-> header ;

while (my $csv_line = <$csv_fh>) {
	say "$csv_line->{ID},$csv_line->{Gender},$csv_line->{Name}" ;
	}

############
# produces #
############
# 1,m,Dave
# 2,m,Mike
# 3,f,Jane
# 4,f,Sarah

###################################################################
# example 2 - headerless output - from a csv file with header row #
###################################################################

# all columns...replicating the csv file (except header row)

while (my $csv_line = <$csv_fh>) {
	say $csv_line ;
	}
	
############
# produces #
############
# 1,Dave,14 Hopper Ave,22,m,American,1923
# 2,Mike,20 Crinkle Road,32,m,British,222
# 3,Jane,2 Chain Close,42,f,Canadian,333
# 4,Sarah,4 Penrose Place,44,f,Irish,444

###############################################################
# example 2 - header output - from a csv file with header row #
###############################################################

# header => 1 must be set to use the print/say ->header feature

# full header - full data (replicating csv file - including header row)

my $csv    = Text::CSV_XS->new(sep_char => ',' , binary => 1, decode_utf8 => 1) ;
my $csv_fh = Tie::Handle::CSV->new(
                                   file   => 'Header_Row_Tie_Handle.csv' ,
                                   binary => 1 ,
                                   header => 1 ,
                                   csv_parser => $csv
                                  ) ;
say $csv_fh->header ;

while (my $csv_line = <$csv_fh>) {
	say $csv_line ;
	}

############
# produces #
############
# ID,Name,Address,Age,Gender,Nationality,Tel
# 1,Dave,14 Hopper Ave,22,m,American,1923
# 2,Mike,20 Crinkle Road,32,m,British,222
# 3,Jane,2 Chain Close,42,f,Canadian,333
# 4,Sarah,4 Penrose Place,44,f,Irish,444

###############################################################
# example 3 - header output - from a csv file with header row #
###############################################################

# can we print the entire header, but only selected columns...

my $csv    = Text::CSV_XS->new(sep_char => ',' , binary => 1, decode_utf8 => 1) ;
my $csv_fh = Tie::Handle::CSV->new(
                                   file   => 'Header_Row_Tie_Handle.csv' ,
                                   binary => 1 ,
                                   header => 1 ,
                                   csv_parser => $csv
                                  ) ;
say $csv_fh->header ;

while (my $csv_line = <$csv_fh>) {
	say "$csv_line->{ID},$csv_line->{Gender},$csv_line->{Name}" ;
	}
	
# yes - we can print entire header plus selected columns
# but the print hdeader and print selected columns in the script
# are independent of each other...so the output does not align

############
# produces #
############
# ID,Name,Address,Age,Gender,Nationality,Tel
# 1,m,Dave
# 2,m,Mike
# 3,f,Jane
# 4,f,Sarah
