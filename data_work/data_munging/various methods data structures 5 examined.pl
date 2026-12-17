##############################################
# perl datamunging5 various methods examined #
##############################################

# hash of array of hashes

# not just pushing the hash key values to an array
# but pushing the hash values to a specific hash key
# which becomes the array name
# counting occurence of hash key in hash of array of hashes

#################################################################
# in this case - counting occurence of 'period'                #
# as we have declared 'period' as the array / hash key here... #
# push ( @{ $outerhash{$period} } , $hash_ref)                 #
################################################################

# if we wanted to count a different array / hash key...
# we would need to push to a different array / hash key
# e.g. push ( @{ $outerhash{$composer} } , $hash_ref) 

# using 'scalar' function in a foreach loop
# rather than standard hash/key count - $hash{$key}++ in the while loop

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

foreach my $thing (keys %outerhash) {
	my $count = scalar @{ $outerhash{$thing} } ;
	print "Period $thing:\tappears $count times\n" ;
	}
exit ;
############
# produces #
############
# Period 20th Century:	appears 3 times
# Period Baroque:	appears 1 times
# Period Romantic:	appears 2 times
# Period Classical:	appears 1 times
