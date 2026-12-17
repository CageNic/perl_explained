##############################################
# perl datamunging3 various methods examined #
##############################################

# array of hashes

#################################################
# this method doesn't work                      #
# only adds the first line of data from file    #
#################################################

# hash = (
#          'composer' => 'name1'   ,
#          'period'   => 'period1' ,
#          'number'   => 'number1'
#         ) ;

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
        my %hash ;
	###############################
	$hash{'composer'} = $composer ; 
	$hash{'period'}   = $period   ; 
	$hash{'number'}   = $number   ;
        ############################### 
	@array = (\%hash) ;
}
close $fh ;
print Dumper (\@array) ;
exit ;
############
# produces #
############
$VAR1 = [
          {
            'composer' => 'Vaughan Williams',
            'number' => '9',
            'period' => '20th Century'
          }
        ];
