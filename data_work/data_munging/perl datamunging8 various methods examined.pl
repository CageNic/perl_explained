##############################################
# perl datamunging8 various methods examined #
##############################################

###############################################################################################################
# creating a hash of array of hashes from csv file                                                            #
# where an additional row is added (and column name                                                           #
# which is the name of the file                                                                               #
# use push to achieve this                                                                                    #
# the hash slice is created in the while loop                                                                 #
# the hash is then pushed to an array                                                                         #
# based on conditions of a column in the csv file                                                             #
# data is pushed to hash of array (keys) - these keys being declared in the script                            #
# they are not from the .csv file - i.e. the csv file does not contain a header row 'Public' or 'StakeHolder' #
###############################################################################################################


#!/usr/bin/perl
use strict ;
use warnings ;
use Text::CSV ;
use Data::Dumper ;
use feature 'say' ;

my $file = 'testDB.csv' ;
die "file supplied does not exist" unless -f $file ;

my $csv = Text::CSV->new({sep_char => ',',binary => 1, decode_utf8 => 1}) ;

open (my $fh,'<:encoding(utf8)',$file) or die $! ;
 
# grab the header row (which is an array) and use as database field names
# push the additional column 'FIELDS' to the header row

my @fields = @{ $csv->getline($fh) } ;
push (@fields,"FILE") ;

# test
print join ("\n",@fields) ;

########################
# $row is an array ref #
########################

# array to hold the hash for array of hashes
# outer hash to hold the array of hashes

my %outerhash ;
my @array ;
while (my $row = $csv->getline($fh)) {
	chomp $row ;
	
	#######################################
	# add the file name as the end column #
	#######################################
	push (@{$row},$file) ;
	my %data ;
	
	# use the header row as hash keys ( @fields...from my @fields = @{ $csv->getline($fh) } )
	# assign each hash key to values - i.e. the rows - @{$row}
	
	@data{@fields} = @{$row} ;
	
	##########################
	# create array of hashes #
	##########################
	
	push (@array,\%data) ;
	
	##############################################################################################
	# create the hash of array of hashes based on a condition                                    #
	# where the keys 'Public' and 'Stakeholder' are created for the purpuse of pushing data onto #
	# they do not exist as a column name from the csv file                                       #
	# they are added in the script                                                               #
	##############################################################################################
	
	push ( @{$outerhash{'Public'}},\%data)      if $data{CodingID} =~ /^2/ ;
	push ( @{$outerhash{'Staheholder'}},\%data) if $data{CodingID} =~ /^7/ ;
}
close $fh ;
say Dumper (\%outerhash) ;
exit ;
