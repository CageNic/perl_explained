##################################
# perl text csv examined part 36 #
##################################

###################
# array of hashes #
###################

################################################################
# using map in the $csv->print statement inside the while loop #
################################################################

#################################################################################
# this method (as in perl text csv examined part15) creating an array of hashes #
# using a hash slice to get the data                                            #
# not needing $csv->column_names                                                #
# not needing getline_hr                                                        #
#################################################################################

###################################################################################################
# RID,ARTIST,ALBUM,GENRE,FORMAT,SALES,AUDIENCE,TALENT,RATING,NATIONALITY                          #
# 1,Bob Lamour,Love Album,Croon,mp3,1000,Young,No,5/10,USA                                        #
# 2,Dave Rock,Rock the clock,Rock,flac,2000,Old,Yes,5/10,UK                                       #
# 3,Bob 'The Block' Dog,Glove Puppet,Metal,ogg,3000,Young,No,5/10,USA                             #
# 4,Mike the mechanic,Smooth,Jazz,CD,4000,Old,Yes,5/10,UK                                         #
# 1,An added artist,An added album,An added genre,An added format,An added sale,Young,No,5/10,USA #
###################################################################################################

#!/usr/bin/perl
use strict ;
use warnings ;
use feature 'say' ;
use Data::Dumper ;
use Text::CSV ;

my $csv = Text::CSV->new(
                          { sep_char => ',' ,
                            binary   =>  1   ,
                            auto_diag => 1
                          }
                         ) ;
my $file = 'tester.csv' ;
open (my $fh,'<:encoding(utf8)',$file) ;

# grab the header row in an array
my @fields = @{ $csv->getline($fh) } ;

# test it
# say join (',',@fields);
############
# produces #
############
# RID,ARTIST,ALBUM,GENRE,FORMAT,SALES,AUDIENCE,TALENT,RATING,NATIONALITY

# create the holding array that the hash is pushed onto
# needs to be global - not declared in the loop
my @array ;

while (my $row = $csv->getline($fh)) {
	
	# create the hash
	my %data ;
	# create the hash slice
	# de-reference the array ref '$row'
	@data{@fields} = @{$row} ;
	
	# print something in the while loop
	say "$data{RID},$data{GENRE}" ;
	
	# push the hash onto the holding array
	# to create an array of hashes ;
	push (@array , \%data) ;
}
close $fh ;
say Dumper (\@array) ;
############
# produces #
############
# 1,Croon
# 2,Rock
# 3,Metal
# 4,Jazz
# 1,An added genre

# $VAR1 = [
#          {
#            'ALBUM' => 'Love Album',
#            'AUDIENCE' => 'Young',
#            'GENRE' => 'Croon',
#            'TALENT' => 'No',
#            'RATING' => '5/10',
#            'NATIONALIT' => 'USA',
#            'FORMAT' => 'mp3',
#            'SALES' => '1000',
#            'ARTIST' => 'Bob Lamour',
#            'RID' => '1'
#          },
#          {
#            'RID' => '2',
#            'ARTIST' => 'Dave Rock',
#            'SALES' => '2000',
#            'NATIONALIT' => 'UK',
#            'FORMAT' => 'flac',
#            'RATING' => '5/10',
#            'TALENT' => 'Yes',
#            'GENRE' => 'Rock',
#            'ALBUM' => 'Rock the clock',
#            'AUDIENCE' => 'Old'
#          },
#          {
#            'FORMAT' => 'ogg',
#            'NATIONALIT' => 'USA',
#            'SALES' => '3000',
#            'RID' => '3',
#            'ARTIST' => 'Bob \'The Block\' Dog',
#            'AUDIENCE' => 'Young',
#            'ALBUM' => 'Glove Puppet',
#            'GENRE' => 'Metal',
#            'RATING' => '5/10',
#            'TALENT' => 'No'
#          },
#          {
#            'AUDIENCE' => 'Old',
#            'ALBUM' => 'Smooth',
#            'GENRE' => 'Jazz',
#            'TALENT' => 'Yes',
#            'RATING' => '5/10',
#            'NATIONALIT' => 'UK',
#            'FORMAT' => 'CD',
#            'SALES' => '4000',
#            'RID' => '4',
#            'ARTIST' => 'Mike the mechanic'
#          },
#          {
#            'ARTIST' => 'An added artist',
#            'RID' => '1',
#            'SALES' => 'An added sale',
#            'NATIONALIT' => 'USA',
#            'FORMAT' => 'An added format',
#            'RATING' => '5/10',
#            'TALENT' => 'No',
#            'GENRE' => 'An added genre',
#            'AUDIENCE' => 'Young',
#            'ALBUM' => 'An added album'
#          }
#        ];

#########################
# $csv->print statement #
#########################

########################
# naming the hash keys #
########################

# change the holding @array to an array ref

my $structure = \@array ;
$csv->say(*STDOUT, [ @$_{qw{ RID ARTIST ALBUM GENRE FORMAT SALES AUDIENCE TALENT RATING NATIONALITY  }} ]) for @{$structure} ;

############
# produces #
############
# 1,"Bob Lamour","Love Album",Croon,mp3,1000,Young,No,5/10,USA
# 2,"Dave Rock","Rock the clock",Rock,flac,2000,Old,Yes,5/10,UK
# 3,"Bob 'The Block' Dog","Glove Puppet",Metal,ogg,3000,Young,No,5/10,USA
# 4,"Mike the mechanic",Smooth,Jazz,CD,4000,Old,Yes,5/10,UK
# 1,"An added artist","An added album","An added genre","An added format","An added sale",Young,No,5/10,USA

#########
# or... #
#########

foreach my $element (@$structure) {
	$csv->say ( *STDOUT , [ "@{$element}{qw( RID ARTIST ALBUM GENRE FORMAT SALES AUDIENCE TALENT RATING NATIONALITY )}" ] ) ;
	}

#################
# using a slice #
#################

###############################################################
# the hash keys are held in @fields from the getline function #
###############################################################

foreach my $element (@array) {
	$csv->say( *STDOUT,[ @{$element}{@fields} ] )
}






############
# produces #
############
# 1,"Bob Lamour","Love Album",Croon,mp3,1000,Young,No,5/10,USA
# 2,"Dave Rock","Rock the clock",Rock,flac,2000,Old,Yes,5/10,UK
# 3,"Bob 'The Block' Dog","Glove Puppet",Metal,ogg,3000,Young,No,5/10,USA
# 4,"Mike the mechanic",Smooth,Jazz,CD,4000,Old,Yes,5/10,UK
# 1,"An added artist","An added album","An added genre","An added format","An added sale",Young,No,5/10,USA

#############
# using map #
#############

####################################################################################
# needs to be in the while loop that is reading the csv file into a data structure #
# you can use it to print all keys                                                 #
# rather than individual keys                                                      #
# and can be effective when wanting to print all columns with an if condition      #
####################################################################################

while (my $row = $csv->getline($fh)) {
	my %data ;
	@data{@fields} = @{$row} ;
	# say "$data{RID},$data{GENRE}" ;
	if ( $data{RID} > 2 ) {
		$csv->say (*STDOUT, [ map { $data{$_} } @fields ]);
	}
	# push the hash onto the holding array
	# to create an array of hashes ;
	push (@array , \%data) ;
}
close $fh ;