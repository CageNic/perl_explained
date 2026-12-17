##############################################
# perl datamunging2 various methods examined #
##############################################

###################
# array of hashes #
###################

# using a hash slice

#!/usr/bin/perl
use strict ;
use warnings ;
use Data::Dumper ;
use diagnostics ;

my @array ;
my $file = "variousmethods.txt" ;
open (my $fh,'<',$file) ;
while (my $lines = <$fh>) {
	chomp $lines ;
	my @slice = qw(composer period number) ;
        my %hash ;
	@hash{@slice} = split (/,/,$lines) ;
	push (@array,\%hash) ;
}
close $fh ;
print Dumper (\@array) ;
exit ;
############
# produces #
############
$VAR1 = [
          {
            'period' => 'Baroque',
            'composer' => 'J.S. Bach',
            'number' => '0'
          },
          {
            'composer' => 'Brahms',
            'number' => '4',
            'period' => 'Romantic'
          },
          {
            'composer' => 'Hayd',
            'number' => '104',
            'period' => 'Classical'
          },
          {
            'period' => '20th Century',
            'number' => '7',
            'composer' => 'Prokofiev'
          },
          {
            'composer' => 'Schubert',
            'number' => '9',
            'period' => 'Romantic'
          },
          {
            'period' => '20th Century',
            'number' => '7',
            'composer' => 'Sibelius'
          },
          {
            'number' => '9',
            'composer' => 'Vaughan Williams',
            'period' => '20th Century'
          }
        ];
