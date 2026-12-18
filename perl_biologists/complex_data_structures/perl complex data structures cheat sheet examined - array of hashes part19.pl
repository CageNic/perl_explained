##############################################################################
# perl complex data structures cheat sheet examined - array of hashes part19 #
##############################################################################

#################
# altering data #
#################

#############################
# creating a hash of arrays #
#############################

###############################
# creating an array of arrays #
###############################

# this creates a unique key - and appends data to it

# we have multiple mentions of the same band
# these mentions of the same band have various formats
# we can append the formats to the band
# so that we have one record for each band, and their formats as arrays
# the band is a hash key

# we can also manipulate it so that we produce the format count with the format
# just a print statement being pushed

#!/usr/bin/perl
use strict;
use warnings;
use Data::Dump qw(dd);

my %hoa;
my @aoa;

###########################################
# create a header row for array of arrays #
###########################################

push ( @aoa , ['Band','Format','Totals'] );

while (<DATA>) {
 chomp;
 my @array = split (/,/,$_) ;
 
 ########################
 # create hash of array #
 ########################
 push ( @{$hoa{$array[0]}} , $array[1]."=".$array[2] ) ;
 
 ##########################
 # create array of arrays #
 ##########################
 
 push ( @aoa , \@array );
}
dd (\%hoa);
dd (\@aoa);

############
# produces #
############
{
  "alice in chains" => ["mp3=1000", "ogg=400"],
  "nirvana"         => ["mp3=10000", "flac=100"],
  "pearl jam"       => ["CD=10000", "mp3=8000"],
  "soundgarden"     => ["wav=200", "mp3=1000"],
}

[
  ["Band", "Format", "Totals"],
  ["alice in chains", "mp3", "1000"],
  ["alice in chains", "ogg", "400"],
  ["nirvana", "mp3", "10000"],
  ["nirvana", "flac", "100"],
  ["soundgarden", "wav", "200"],
  ["soundgarden", "mp3", "1000"],
  ["pearl jam", "CD", "10000"],
  ["pearl jam", "mp3", "8000"],
]




__DATA__
alice in chains,mp3,1000
alice in chains,ogg,400
nirvana,mp3,10000
nirvana,flac,100
soundgarden,wav,200
soundgarden,mp3,1000
pearl jam,CD,10000
pearl jam,mp3,8000
