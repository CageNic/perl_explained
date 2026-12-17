##################################
# perl text csv examined part 46 #
##################################

# using Text::xSV::Slurp

###################
# array of arrays #
###################
# using row_grep to match rows containing Seattle or Aberdeen

# cat bands.csv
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
use Text::xSV::Slurp ;
use Data::Dumper ;

my $data = xsv_slurp (file  => 'bands.csv' ,
                      shape => 'aoa' , 
                      row_grep => sub { return grep /seattle|aberdeen/i , @{$_[0]} } ,
                      text_csv => {sep_char => ',' , binary => 1}
                      ) ;
print Dumper ($data) ;
############
# produces #
############
$VAR1 = [
          [
            '1',
            'AIC',
            '1,000,000',
            'mp3',
            'Seattle'
          ],
          [
            '2',
            'Soundgarden',
            '2,000,000',
            'flac',
            'Seattle'
          ],
          [
            '3',
            'Nirvana',
            '10,000,000',
            'ogg',
            'Aberdeen'
          ],
          [
            '4',
            'Pearl Jam',
            '20,000,000',
            'vorbis',
            'Seattle'
          ]
        ];

