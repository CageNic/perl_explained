##################################
# perl text csv examined part 44 #
##################################

# using Text::xSV::Slurp

###################
# array of hashes #
###################

# using col_grep to select a key or keys (i.e. column names of the files)
# using row_grep to match values of these keys (data in the specified keys - column names)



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

# include only keys - band region - col_grep
# match only values with Seattle  - row_grep

my $data = xsv_slurp (file  => 'bands.csv' ,
                      shape => 'aoh' ,
                      col_grep => sub { return 'band' , 'region' } ,
                      row_grep => sub { return grep /seattle/i , values %{$_[0]} } ,
                      text_csv => {sep_char => ',' , binary => 1}
                      ) ;
print Dumper ($data) ;
############
# produces #
############
$VAR1 = [
          {
            'band' => 'AIC',
            'region' => 'Seattle'
          },
          {
            'band' => 'Soundgarden',
            'region' => 'Seattle'
          },
          {
            'region' => 'Seattle',
            'band' => 'Pearl Jam'
          }
        ];
