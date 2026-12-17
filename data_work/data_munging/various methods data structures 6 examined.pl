##############################################
# perl datamunging6 various methods examined #
##############################################

# hash of array of hashes

# methods of printing - map vs foreach

# map need a foreach loop to get to the array/key that holds the hash keys/values
# in this case...'period' - because of - push ( @{ $outerhash{$period} } , $hash_ref)
# so - foreach to get to '20th Century' 'Baroque' etc.
# then map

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
	push ( @{ $outerhash{$period} } , $hash_ref) ;
}
close $fh ;

#################
# foreach - map #
#################

foreach my $thing (keys %outerhash) { # $thing is each period
print map { "$thing\t$_->{composer}\t$_->{number}\n" } @{$outerhash{$thing}} ; 
	}
############
# produces #
############
# 20th Century	Prokofiev	7
# 20th Century	Sibelius	7
# 20th Century	Vaughan Williams	9
# Baroque	J.S. Bach	0
# Classical	Hayd	104
# Romantic	Brahms	4
# Romantic	Schubert	9

print "\n\n" ;

#####################
# foreach - foreach #
#####################

foreach my $thing ( keys %outerhash ) {
	foreach my $arraykey ( @{ $outerhash{$thing} } ) {    # array in hash
	print "$thing\t$arraykey->{composer} $arraykey->{number}\n";
	}
  }	
############
# produces #
############
# 20th Century	Prokofiev 7
# 20th Century	Sibelius 7
# 20th Century	Vaughan Williams 9
# Classical	Hayd 104
# Romantic	Brahms 4
# Romantic	Schubert 9
# Baroque	J.S. Bach 0

exit ;
