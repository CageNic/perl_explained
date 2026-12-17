##############################################
# perl datamunging4 various methods examined #
##############################################

# hash of array of hashes

# not just pushing the hash key values to an array
# but pushing the hash values to a specific hash key
# which becomes the array name

#!/usr/bin/perl
use strict ;
use warnings ;
use Data::Dumper ;

my %outerhash ;
my $file = "variousmethods.txt" ;
open (my $fh,'<',$file) ;
while (my $lines = <$fh>) {
	chomp $lines ;
	my ($composer,$period,$number) = split (/,/,$lines) ;
	my $hash_ref =	{ 
                         'composer' => $composer ,
	                 'number'   => $number
                        } ;
	push ( @{ $outerhash{$period} } , $hash_ref) 
}
close $fh ;
print Dumper (\%outerhash) ;
exit ;
############
# produces #
############
$VAR1 = {
          'Romantic' => [
                          {
                            'composer' => 'Brahms',
                            'number' => '4'
                          },
                          {
                            'number' => '9',
                            'composer' => 'Schubert'
                          }
                        ],
          '20th Century' => [
                              {
                                'number' => '7',
                                'composer' => 'Prokofiev'
                              },
                              {
                                'composer' => 'Sibelius',
                                'number' => '7'
                              },
                              {
                                'composer' => 'Vaughan Williams',
                                'number' => '9'
                              }
                            ],
          'Baroque' => [
                         {
                           'composer' => 'J.S. Bach',
                           'number' => '0'
                         }
                       ],
          'Classical' => [
                           {
                             'composer' => 'Hayd',
                             'number' => '104'
                           }
                         ]
        };
