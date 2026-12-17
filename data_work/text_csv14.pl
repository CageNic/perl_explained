
#################################
# perl text csv examined part15 #
#################################

# various methods using Text::CSV to get column names as hash keys

###################################################################################################
# RID,ARTIST,ALBUM,GENRE,FORMAT,SALES,AUDIENCE,TALENT,RATING,NATIONALITY                          #
# 1,Bob Lamour,Love Album,Croon,mp3,1000,Young,No,5/10,USA                                        #
# 2,Dave Rock,Rock the clock,Rock,flac,2000,Old,Yes,5/10,UK                                       #
# 3,Bob 'The Block' Dog,Glove Puppet,Metal,ogg,3000,Young,No,5/10,USA                             #
# 4,Mike the mechanic,Smooth,Jazz,CD,4000,Old,Yes,5/10,UK                                         #
# 1,An added artist,An added album,An added genre,An added format,An added sale,Young,No,5/10,USA #
###################################################################################################

############
# method 1 #
############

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
my $file = 'test2.csv' ;
open (my $fh,'<:encoding(utf8)',$file) ;

# before the while loop...
# grab the 1st line of data - the header row
# $csv->column_names($csv->getline($fh)) ;

# test it
# say join (',' ,  $csv->column_names) ;
############
# produces #
############
# RID,ARTIST,ALBUM,GENRE,FORMAT,SALES,AUDIENCE,TALENT,RATING,NATIONALITY

# start the while loop...

# while (my $row =  $csv->getline_hr($fh)) {
# 	say $row->{ARTIST};
# }
# close $fh ;

##########################################
# method 2 - creating an array of hashes #
# using a hash slice to get the data     #
# not needing $csv->column_names         #
# not needing getline_hr                 #
##########################################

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

# both ID 1 are captured in array of hashes
 
1,Croon
2,Rock
3,Metal
4,Jazz
1,An added genre

$VAR1 = [
          {
            'FORMAT' => 'mp3',
            'AUDIENCE' => 'Young',
            'ARTIST' => 'Bob Lamour',
            'RID' => '1',
            'RATING' => '5/10',
            'ALBUM' => 'Love Album',
            'TALENT' => 'No',
            'GENRE' => 'Croon',
            'SALES' => '1000',
            'NATIONALITY' => 'USA'
          },
          {
            'FORMAT' => 'flac',
            'AUDIENCE' => 'Old',
            'ARTIST' => 'Dave Rock',
            'RID' => '2',
            'RATING' => '5/10',
            'ALBUM' => 'Rock the clock',
            'TALENT' => 'Yes',
            'GENRE' => 'Rock',
            'SALES' => '2000',
            'NATIONALITY' => 'UK'
          },
          {
            'FORMAT' => 'ogg',
            'AUDIENCE' => 'Young',
            'ARTIST' => 'Bob \'The Block\' Dog',
            'RID' => '3',
            'RATING' => '5/10',
            'ALBUM' => 'Glove Puppet',
            'TALENT' => 'No',
            'GENRE' => 'Metal',
            'SALES' => '3000',
            'NATIONALITY' => 'USA'
          },
          {
            'FORMAT' => 'CD',
            'AUDIENCE' => 'Old',
            'ARTIST' => 'Mike the mechanic',
            'RID' => '4',
            'RATING' => '5/10',
            'ALBUM' => 'Smooth',
            'TALENT' => 'Yes',
            'GENRE' => 'Jazz',
            'SALES' => '4000',
            'NATIONALITY' => 'UK'
          },
          {
            'FORMAT' => 'An added format',
            'AUDIENCE' => 'Young',
            'ARTIST' => 'An added artist',
            'RID' => '1',
            'RATING' => '5/10',
            'ALBUM' => 'An added album',
            'TALENT' => 'No',
            'GENRE' => 'An added genre',
            'SALES' => 'An added sale',
            'NATIONALITY' => 'USA'
          }
        ];
        
        
# array of hashes is easy to print via the $csv->print $csv->say method

$csv->eol("\n") ;

# print the header row (captured in @fields
$csv->say(*STDOUT,\@fields) ;
#########################
# produces - csv string #
#########################
# RID,ARTIST,ALBUM,GENRE,FORMAT,SALES,AUDIENCE,TALENT,RATING,NATIONALITY

# print all the data...using @fields as the slice
# needs [ ]

foreach my $element (@array) {
	$csv->say( *STDOUT,[ @{$element}{@fields} ] )
}
############
# produces #
############
1,"Bob Lamour","Love Album",Croon,mp3,1000,Young,No,5/10,USA
2,"Dave Rock","Rock the clock",Rock,flac,2000,Old,Yes,5/10,UK
3,"Bob 'The Block' Dog","Glove Puppet",Metal,ogg,3000,Young,No,5/10,USA
4,"Mike the mechanic",Smooth,Jazz,CD,4000,Old,Yes,5/10,UK
1,"An added artist","An added album","An added genre","An added format","An added sale",Young,No,5/10,USA

########################################
# slicing the slice - to limit columns # ;
########################################
my @slice = ('RID','ALBUM','ARTIST') ;
$csv->say(*STDOUT,\@slice) ;
foreach my $thing (@array) {
	$csv->say( *STDOUT,[ @{$thing}{@slice} ] ) ;
}
############
# produces #
############
RID,ALBUM,ARTIST
1,"Love Album","Bob Lamour"
2,"Rock the clock","Dave Rock"
3,"Glove Puppet","Bob 'The Block' Dog"
4,Smooth,"Mike the mechanic"
1,"An added album","An added artist"








	


