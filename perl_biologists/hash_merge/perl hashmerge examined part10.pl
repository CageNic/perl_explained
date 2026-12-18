#########################################
# perl combining hashes examined part10 #
#########################################

# merge hash of arrays

######################################
# version1 - duplicate values remain #
######################################

#!/usr/bin/perl
use strict ;
use warnings ;
use Data::Dumper ;

my %hash1 = (
			Jack    => [1,1,2,7] ,
			Antione => [2,1]
			) ;
			
my %hash2 = (
			 'Jack'    => [1,3] ,
			 'Antione' => [2,4] ,
			 'Alex'    => [2,3,4]
			) ;

my %merged ;
foreach my $hash (\%hash1,\%hash2) {
	foreach my $k (keys %$hash) {
		push ( @{$merged{$k}} , @{$hash->{$k}} ) ;
		}
	} 
print Dumper (\%merged) ;
############
# produces #
############
$VAR1 = {
          'Antione' => [
                         2,
                         1,
                         2,
                         4
                       ],
          'Jack' => [
                      1,
                      1,
                      2,
                      7,
                      1,
                      3
                    ],
          'Alex' => [
                      2,
                      3,
                      4
                    ]
       };

####################################################################################
# version2 - exclude value duplication - ensure values (array elements) are unique #
####################################################################################

#!/usr/bin/perl
use strict ;
use warnings ;
use Data::Dumper ;
use List::MoreUtils qw(uniq) ;

my %hash1 = (
			Jack    => [1,1,2,7] ,
			Antione => [2,1]
			) ;
			
my %hash2 = (
			 'Jack'    => [1,3] ,
			 'Antione' => [2,4] ,
			 'Alex'    => [2,3,4]
			) ;
			
my %merged ;
foreach my $hash (\%hash1,\%hash2) {
	foreach my $key (keys %$hash) {
		@{$merged{$key}} = uniq ( @{$merged{$key}} , @{$hash->{$key}} ) ;
	}
 }
print Dumper (\%merged) ;
exit ;
############
# produces #
############
$VAR1 = {
          'Jack' => [
                      1,
                      2,
                      7,
                      3
                    ],
          'Antione' => [
                         2,
                         1,
                         4
                       ],
          'Alex' => [
                      2,
                      3,
                      4
                    ]
        };



