###################
# DBM::Deep part6 #
###################

# cat MasterBands.csv

# id,band,sales,format,region
# 1,AIC,"1,000,000",mp3,Seattle
# 2,Soundgarden,"2,000,000",flac,Seattle
# 3,Nirvana,"10,000,000",ogg,Aberdeen
# 4,Pearl Jam,"20,000,000",vorbis,Seattle
# 5,Mud Honey,"3,000,000",vinyl,not sure
# 6,The Smashing Pumpkins,"4,000,000",CD,not sure
 
#!/usr/bin/perl
use strict ;
use warnings ;
use DBM::Deep ;
use feature 'say' ;
use Data::Dumper ;
use Text::CSV::Slurp ;

###############################################
# test a .csv file as the data source         #
# create an array of hashes                   #
# tie this array of hashes directly to a file #
# using DBM::Deep                             #
###############################################

my $master_file = 'MasterBands.csv' ;
my $slurp = Text::CSV::Slurp->new() ;

##################################
# tie this to an array of hashes #
##################################

my $data = DBM::Deep->new(
                        file => "foobar.db" ,
                        type => DBM::Deep->TYPE_ARRAY
                               ) ;
$data = $slurp->load(file => $master_file) ;

##################
# data structure #
##################
# $VAR1 = [
#          {
#            'sales' => '1,000,000',
#            'region' => 'Seattle',
#            'band' => 'AIC',
#            'format' => 'mp3',
#            'id' => '1'
#          },
#          {
#            'sales' => '2,000,000',
#            'region' => 'Seattle',
#            'band' => 'Soundgarden',
#            'format' => 'flac',
#            'id' => '2'
#          },
#          {
#            'band' => 'Nirvana',
#            'region' => 'Aberdeen',
#            'sales' => '10,000,000',
#            'id' => '3',
#            'format' => 'ogg'
#          },
#          {
#            'sales' => '20,000,000',
#            'band' => 'Pearl Jam',
#            'region' => 'Seattle',
#            'id' => '4',
#            'format' => 'vorbis'
#          },
#          {
#            'id' => '5',
#            'format' => 'vinyl',
#            'sales' => '3,000,000',
#            'band' => 'Mud Honey',
#            'region' => 'not sure'
#          },
#          {
#            'id' => '6',
#            'format' => 'CD',
#            'band' => 'The Smashing Pumpkins',
#            'region' => 'not sure',
#            'sales' => '4,000,000'
#          }
#        ];

##################################
# check the tied array of hashes #
##################################

foreach my $element (@{$data}) {
	say "$element->{band}\t$element->{region}" ;
}

#############################
# clear the array reference #
#############################

$data->clear() ;
say Dumper ($data) ;
exit ;

############
# produces #
############
# AIC     Seattle
# Soundgarden     Seattle
# Nirvana Aberdeen
# Pearl Jam       Seattle
# Mud Honey       not sure
# The Smashing Pumpkins   not sure

# test the cleared array reference
# printing Dumper on a cleared array reference
# it no longer holds any elements - so
# Can't call method "clear" on unblessed reference at perl dbm deep examined part6.pl line 103.
