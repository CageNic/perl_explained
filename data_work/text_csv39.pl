##################################
# perl text csv examined part 40 #
##################################

# using Text::CSV::Slurp to compare 2 files

# there is only the need for one foreach loop

# note the use of both hashes in the same foreach loop...
# the variable $id being the key to both hashes

# each file is tied to a hash
# much like Text::CSV, we can use the headers as hash reference keys
# there is no need for any getline or getline_hr when doing this
# we load the file, and use map to give the key (from the header), a meaningless value (1)

# cat MasterBands.csv
# id,band,sales,format,region
# 1,AIC,"1,000,000",mp3,Seattle
# 2,Soundgarden,"2,000,000",flac,Seattle
# 3,Nirvana,"10,000,000",ogg,Aberdeen
# 4,Pearl Jam,"20,000,000",vorbis,Seattle
# 5,Mud Honey,"3,000,000",vinyl,not sure
# 6,The Smashing Pumpkins,"4,000,000",CD,not sure

# cat bands1.csv
# id,band,sales,format,region
# 1,AIC,"1,000,000",mp3,Seattle
# 2,Soundgarden,"2,000,000",flac,Seattle
# 3,Nirvana,"10,000,000",ogg,Aberdeen
# 4,Pearl Jam,"20,000,000",vorbis,Seattle
# 10,Unique Band,1000,all formats,nowhere

#!/usr/bin/perl
use strict ;
use warnings ;
use Text::CSV::Slurp ;

my $file1       = 'bands1.csv' ;
my $master_file = 'MasterBands.csv' ;

my %data1      = map { $_->{id} => 1 } @{Text::CSV::Slurp->load(file => $file1) } ;
my %MasterData = map { $_->{id} => 1 } @{Text::CSV::Slurp->load(file => $master_file) } ;

# print the keys file1 if they do not exist in the MasterData

foreach my $id (keys %data1, keys %MasterData) {
	unless (exists $MasterData{$id}) {
		print "ID $id only exists in $file1"  , "\n" ;
	}
}
exit ;
############
# produces #
############
# ID 10 only exists in bands1.csv
