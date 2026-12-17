#################################################
# perl data munging1 - various methods examined #
#################################################
###################
# array of hashes #
###################

# note that in all datamunging various methods examined
# when in the while loop...
# the hash, hash reference or anonymous hash that is being pushed
# onto the array, or hash of array
# must be wrapped with { }
# push (@array,{
#               'name'   => 'value' ,
#               'number' => 'value
#              } ;
# or...
#
# hash_ref = {
#             'name'   => 'value' ,
#             'number' => 'value
#            } ;
# push (@array,$hash_ref)

###################################
# cat variousmethods.txt          #
###################################
# J.S. Bach,Baroque,0             #
# Brahms,Romantic,4               #
# Hayd,Classical,104              #
# Prokofiev,20th Century,7        #
# Schubert,Romantic,9             #
# Sibelius,20th Century,7         #
# Vaughan Williams,20th Century,9 #
###################################

#!/usr/bin/perl
use strict ;
use warnings ;
use Data::Dumper ;

my @array ;
my $file = "variousmethods.txt" ;
open (my $fh,'<',$file) ;
while (my $lines = <$fh>) {
	chomp $lines ;

	my ($composer,$period,$number) = split (/,/,$lines) ;
        push  (@array ,
                       {'composer' => $composer ,
                        'period'   => $period   ,
                        'number'   => $number
                       }
	      ) ;

}
close $fh ;
print Dumper (\@array) ;
exit ;
############
# produces #
############
$VAR1 = [
          {
            'number' => '0',
            'period' => 'Baroque',
            'composer' => 'J.S. Bach'
          },
          {
            'period' => 'Romantic',
            'composer' => 'Brahms',
            'number' => '4'
          },
          {
            'number' => '104',
            'period' => 'Classical',
            'composer' => 'Hayd'
          },
          {
            'number' => '7',
            'composer' => 'Prokofiev',
            'period' => '20th Century'
          },
          {
            'number' => '9',
            'composer' => 'Schubert',
            'period' => 'Romantic'
          },
          {
            'period' => '20th Century',
            'composer' => 'Sibelius',
            'number' => '7'
          },
          {
            'period' => '20th Century',
            'composer' => 'Vaughan Williams',
            'number' => '9'
          }
        ];
