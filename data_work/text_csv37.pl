##################################
# perl text csv examined part 38 #
##################################

###################
# transpose part2 #
###################

#####################################
# using Array::Transpose module #
#####################################

########################################
# Alice In Chains,Sales,3000,4000,5000 #
# SoundGarden,Sales,4000,3000,5000     #
# Pearl Jam,Sales,5000,4000,3000       #
# Nirvana,Sales,4000,5000,3000         #
########################################

#!/usr/bin/perl
use strict ;
use warnings ;
use Text::CSV ;
use Data::Dumper ;
use feature 'say' ;
use Array::Transpose ;

my $csv = Text::CSV->new() ;
my $inner_array_ref ;
my @array ;

open (my $fh,'<','band.csv') or die $! ;
while ($inner_array_ref = $csv->getline($fh)) {
	chomp $inner_array_ref ;
	
	####################################
	# de-reference when standard print #
	####################################
	# say @{$inner_array_ref} ;
	# say '' ;
	# say $inner_array_ref->[0] ;
	# say '' ;
	
	####################################
	# reference for TEXT::CSV print    #
	####################################
	$csv->say ( *STDOUT, $inner_array_ref ) ;
	
	###################################################
	# create the array of arrays needed for transpose #
	###################################################
	
	push (@array,$inner_array_ref) ;
	}
close $fh ;
say Dumper (\@array) ;
############
# produces #
############
# "Alice In Chains",Sales,3000,4000,5000
# SoundGarden,Sales,4000,3000,5000
# "Pearl Jam",Sales,5000,4000,3000
# Nirvana,Sales,4000,5000,3000

# $VAR1 = [
#          [
#            'Alice In Chains',
#            'Sales',
#            '3000',
#            '4000',
#            '5000'
#          ],
#          [
#            'SoundGarden',
#            'Sales',
#            '4000',
#            '3000',
#            '5000'
#          ],
#          [
#            'Pearl Jam',
#            'Sales',
#            '5000',
#            '4000',
#            '3000'
#          ],
#          [
#            'Nirvana',
#            'Sales',
#            '4000',
#            '5000',
#            '3000'
#          ]
#        ];
##############################
# we have an array of arrays #
##############################

# use the transposed module

my @transposed = transpose(\@array) ;
@array = () ; # clear @array
print Dumper (\@transposed) ;

############
# produces #
############
# $VAR1 = [
#           [
#            'Alice In Chains',
#            'SoundGarden',
#            'Pearl Jam',
#            'Nirvana'
#          ],
#          [
#            'Sales',
#            'Sales',
#            'Sales',
#            'Sales'
#          ],
#          [
#            '3000',
#            '4000',
#            '5000',
#            '4000'
#          ],
#          [
#            '4000',
#            '3000',
#            '4000',
#            '5000'
#          ],
#          [
#            '5000',
#            '5000',
#            '3000',
#            '3000'
#          ]
#        ]; 
for (@transposed) {
	$csv->say (*STDOUT , $_) ;
}
############
# produces #
############
# "Alice In Chains",SoundGarden,"Pearl Jam",Nirvana
# Sales,Sales,Sales,Sales
# 3000,4000,5000,4000
# 4000,3000,4000,5000
# 5000,5000,3000,3000
