##################################
# perl text csv examined part 14 #
##################################

#*************************************************************************************************#
# the quintessential guide on how to and how not to create complex data structures from csv files #
#*************************************************************************************************#

# contents...
              # hash of hashes (not recommended if duplicate hash keys in file)
              # hash of array of hashes - the lazy way (not reccomended if duplicate hash keys in file)
              # hash of array of hashes - the correct way (using 'push' - recommended whether duplicate hash keys or not)
              
#######################################
# using Tie::Handle::CSV module part5 #
#######################################

##########################################################
# RID,ARTIST,ALBUM,GENRE,FORMAT,SALES                    #
# 1,Bob Lamour,Love Album,Croon,mp3,"1,000"              #           
# 2,Dave Rock,Rock the clock,Rockflac,"2,000"            #
# 3,"Bob 'The Block' Dog",Glove Puppet,Metal,ogg,"3,000" #
# 4,Mike the mechanic,Smooth,Jazz,CD,"4,000"             #
##########################################################

#!/usr/bin/perl
use strict ;
use warnings ;
use Tie::Handle::CSV ;
use Data::Dumper ;
use feature 'say' ;

my %outerhash ;
my $csv = Text::CSV_XS->new({sep_char => ',',binary => 1, decode_utf8 => 1}) ;
my $csv_fh = Tie::Handle::CSV->new(file => 'test2.csv' ,
								     binary => 1 ,
								     header => 1 ,
								     csv_parser => $csv
								   ) ;

##################
# hash of hashes #
##################
							   
while (my $csv_line = <$csv_fh>) {
	# $RID is assigned the values of RID column
	# this is used as array name...which is a key to a hash inside the array
	my $RID = $csv_line->{RID} ;
	
	# SALES is not included - not required
	my $hash_ref = {
		              'ARTIST' => $csv_line->{ARTIST} ,
		              'ALBUM'  => $csv_line->{ALBUM}  ,
		              'GENRE'  => $csv_line->{GENRE}  ,
		              'FORMAT' => $csv_line->{FORMAT} ,
		             } ;
	
	#=========================#
	# create a hash of hashes #	
	#=========================#
	             
    $outerhash{$RID} = $hash_ref ;
	}
 close $csv_fh ;
	
 say Dumper (\%outerhash) ;
############
# produces #
############
 $VAR1 = {
           '4' => {
                   'FORMAT' => 'CD',
                   'ALBUM' => 'Smooth',
                   'GENRE' => 'Jazz',
                   'ARTIST' => 'Mike the mechanic'
                },
          '1' => {
                   'FORMAT' => 'mp3',
                   'ALBUM' => 'Love Album',
                   'GENRE' => 'Croon',
#                   'ARTIST' => 'Bob Lamour'
#                 },
#          '3' => {
#                   'FORMAT' => 'ogg',
#                   'ALBUM' => 'Glove Puppet',
#                   'GENRE' => 'Metal',
#                   'ARTIST' => 'Bob \'The Block\' Dog'
#                 },
#          '2' => {
#                   'FORMAT' => 'flac',
#                   'ALBUM' => 'Rock the clock',
#                   'GENRE' => 'Rock',
#                   'ARTIST' => 'Dave Rock'
#                 }
#        };

######################################
# hash of array of hashes - lazy way #
######################################

while (my $csv_line = <$csv_fh>) {
	# $RID is assigned the values of RID column
	my $RID = $csv_line->{RID} ;

	# SALES is not included - not required
	my $hash_ref = {
		              'ARTIST' => $csv_line->{ARTIST} ,
		              'ALBUM'  => $csv_line->{ALBUM}  ,
		              'GENRE'  => $csv_line->{GENRE}  ,
		              'FORMAT' => $csv_line->{FORMAT} ,
		             } ;
	
	#=======================================#
	# create a lazy hash of array of hashes #	
	#=======================================#
	             
    @{$outerhash{$RID}} = $hash_ref ;
	}
close $csv_fh
############
# produces #
############
 $VAR1 = {
          '4' => [
                   {
                     'FORMAT' => 'CD',
                     'ALBUM' => 'Smooth',
                     'GENRE' => 'Jazz',
                     'ARTIST' => 'Mike the mechanic'
                   }
                 ],
          '1' => [
                   {
                     'FORMAT' => 'mp3',
                     'ALBUM' => 'Love Album',
                     'GENRE' => 'Croon',
                     'ARTIST' => 'Bob Lamour'
                   }
                 ],
          '3' => [
                   {
                     'FORMAT' => 'ogg',
                     'ALBUM' => 'Glove Puppet',
                     'GENRE' => 'Metal',
                     'ARTIST' => 'Bob \'The Block\' Dog'
                  }
                 ],
          '2' => [
                   {
                     'FORMAT' => 'flac',
                     'ALBUM' => 'Rock the clock',
                     'GENRE' => 'Rock',
                     'ARTIST' => 'Dave Rock'
                   }
                 ]
        };
######################################################
# why is this (hash of array of hashes) the lazy way #
######################################################

# the .csv file hash been updated...

# assume there is more than 1 RID key with the same value after the update

#-------------------------------------------------------------------------------#
# 1,Bob Lamour,Love Album,Croon,mp3,"1,000"                                     #
# 1,An added artist,An added album,An added genre,An added format,An added sale #
#-------------------------------------------------------------------------------#

# Firstly, how would hash of hashes deal with it...

##################
# hash of hashes #
##################

#...since it is exclusively hashes - and hash keys must be unique
# it only captures one RID with a "1" value

 $VAR1 = {
          '4' => {
                   'FORMAT' => 'CD',
                   'ALBUM' => 'Smooth',
                   'GENRE' => 'Jazz',
                   'ARTIST' => 'Mike the mechanic'
                },
         '1' => {
                   'FORMAT' => 'An added format',
                   'ALBUM' => 'An added album',
                   'GENRE' => 'An added genre',
                   'ARTIST' => 'An added artist'
                 },
          '3' => {
                   'FORMAT' => 'ogg',
                   'ALBUM' => 'Glove Puppet',
                   'GENRE' => 'Metal',
                   'ARTIST' => 'Bob \'The Block\' Dog'
                 },
          '2' => {
                   'FORMAT' => 'flac',
                   'ALBUM' => 'Rock the clock',
                  'GENRE' => 'Rock',
                   'ARTIST' => 'Dave Rock'
                 }
        };

############################################################################
# and the lazy hash of array of hashes way @{$outerhash{$RID}} = $hash_ref #
############################################################################

# again, the same as the hash of hashes - it doesn't capture both RIDs of "1"

 $VAR1 = {
          '4' => [
                  {
                     'FORMAT' => 'CD',
                     'ALBUM' => 'Smooth',
                     'GENRE' => 'Jazz',
                     'ARTIST' => 'Mike the mechanic'
                   }
                 ],
          '1' => [
                   {
                     'FORMAT' => 'An added format',
                     'ALBUM' => 'An added album',
                     'GENRE' => 'An added genre',
                  }
                 ],
          '3' => [
                   {
                     'ALBUM' => 'Glove Puppet',
                     'GENRE' => 'Metal',
                     'ARTIST' => 'Bob \'The Block\' Dog'
                   }
                 ],
          '2' => [
                   {
                    'FORMAT' => 'flac',
                    'ALBUM' => 'Rock the clock',
                     'GENRE' => 'Rock',
                    'ARTIST' => 'Dave Rock'
                   }
                 ]
        };

#############################################################
# so to effectively capture duplicate keys...and their data #
#                                                           #
# use 'push'                                                #
#############################################################

#***********************************************************************#
# the correct method to creating the perfect hash of array of hashes... #
# which takes care of duplicate IDs                                     #      
#***********************************************************************#      

#########################################
# hash of array of hashes - perfect way #
#########################################

while (my $csv_line = <$csv_fh>) {
	# $RID is assigned the values of RID column
	# this is used as array name...which is a key to a hash inside the array
	my $RID = $csv_line->{RID} ;
	
	# create the hash reference to push to $RID
	# SALES is not included - not required
	my $hash_ref = {
		              'ARTIST' => $csv_line->{ARTIST} ,
		              'ALBUM'  => $csv_line->{ALBUM}  ,
		              'GENRE'  => $csv_line->{GENRE}  ,
		             } ;
	
	#==========================================#
	# create a perfect hash of array of hashes #	
	#==========================================#
	             
    push ( @{$outerhash{$RID}} , $hash_ref ) ;
	}
close $csv_fh 
############
# produces #
############
$VAR1 = {
          '4' => [
                   {
                     'FORMAT' => 'CD',
                     'ALBUM' => 'Smooth',
                     'GENRE' => 'Jazz',
                     'ARTIST' => 'Mike the mechanic'
                   }
                 ],
          '1' => [
                   {
                     'FORMAT' => 'mp3',
                     'ALBUM' => 'Love Album',
                     'GENRE' => 'Croon',
                     'ARTIST' => 'Bob Lamour'
                   },
                   {
                     'FORMAT' => 'An added format',
                     'ALBUM' => 'An added album',
                     'GENRE' => 'An added genre',
                     'ARTIST' => 'An added artist'
                   }
                 ],
          '3' => [
                   {
                     'FORMAT' => 'ogg',
                     'ALBUM' => 'Glove Puppet',
                     'GENRE' => 'Metal',
                     'ARTIST' => 'Bob \'The Block\' Dog'
                   }
                 ],
          '2' => [
                   {
                     'FORMAT' => 'flac',
                     'ALBUM' => 'Rock the clock',
                     'GENRE' => 'Rock',
                     'ARTIST' => 'Dave Rock'
                   }
                 ]
        };
    
																	
		              

