##################################
# perl text csv examined part 43 #
##################################

# using Text::xSV::Slurp

###################
# array of hashes #
###################

# converts any delimited textual data to a  perl data structure
# unlike Text::CSV::Slurp which can create files from data structures
# and data structures from files...
# Text::xSV::Slurp only creates data structures from files
# but it has greater functionality than Text::CSV::Slurp in doing this
# and can declare the shape of the required data in the options
# can use Text::CSV for parsing options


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
                      shape => 'aoh' ,
                      text_csv => {sep_char => ',' , binary => 1}
                      ) ;
print Dumper ($data) ;
############
# produces #
############
$VAR1 = [
          {
            'band' => 'AIC',
            'format' => 'mp3',
            'id' => '1',
            'region' => 'Seattle',
            'sales' => '1,000,000'
          },
          {
            'sales' => '2,000,000',
            'region' => 'Seattle',
            'id' => '2',
            'band' => 'Soundgarden',
            'format' => 'flac'
          },
          {
            'sales' => '10,000,000',
            'region' => 'Aberdeen',
            'id' => '3',
            'format' => 'ogg',
            'band' => 'Nirvana'
          },
          {
            'id' => '4',
            'region' => 'Seattle',
            'sales' => '20,000,000',
            'format' => 'vorbis',
            'band' => 'Pearl Jam'
          },
          {
            'sales' => '3,000,000',
            'region' => 'not sure',
            'id' => '5',
            'band' => 'Mud Honey',
            'format' => 'vinyl'
          },
          {
            'region' => 'not sure',
            'id' => '6',
            'sales' => '4,000,000',
            'band' => 'The Smashing Pumpkins',
            'format' => 'CD'
          }
        ];
