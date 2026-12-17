##################################
# perl text csv examined part 41 #
##################################

# Text::CSV::Slurp can be used to create complex data structures from files
# and files from complex data structures

# natively - without declaring the data structure, a .csv file  with a header row produces a array reference of hashes
# $data is the reference 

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
use Text::CSV::Slurp ;
use Data::Dumper ;

my $master_file = 'MasterBands.csv' ;

# my $slurp = Text::CSV::Slurp->new() ;
# my $data  = $slurp->load(file => $master_file) ; 

# or...

# my $data = Text::CSV::Slurp->load(file => $master_file) ; 

my $slurp = Text::CSV::Slurp->new() ;
my $data  = $slurp->load(file => $master_file) ;

print Dumper ($data) , "\n" ;
exit ;
############
# produces #
############
$VAR1 = [
          {
            'format' => 'mp3',
            'region' => 'Seattle',
            'band' => 'AIC',
            'sales' => '1,000,000',
            'id' => '1'
          },
          {
            'band' => 'Soundgarden',
            'id' => '2',
            'sales' => '2,000,000',
            'format' => 'flac',
            'region' => 'Seattle'
          },
          {
            'sales' => '10,000,000',
            'id' => '3',
            'band' => 'Nirvana',
            'format' => 'ogg',
            'region' => 'Aberdeen'
          },
          {
            'band' => 'Pearl Jam',
            'id' => '4',
            'sales' => '20,000,000',
            'format' => 'vorbis',
            'region' => 'Seattle'
          },
          {
            'id' => '5',
            'sales' => '3,000,000',
            'band' => 'Mud Honey',
            'format' => 'vinyl',
            'region' => 'not sure'
          },
          {
            'format' => 'CD',
            'region' => 'not sure',
            'band' => 'The Smashing Pumpkins',
            'id' => '6',
            'sales' => '4,000,000'
          }
        ];
