##############################################
# perl datamunging7 various methods examined #
##############################################

# hash of array of hashes

# methods of printing - foreach

# note number5 and number6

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

# print Dumper (\%outerhash) ;

print $outerhash{'Romantic'}->[0]->{'composer'} , "\n" ;             # gets specific composer - not in a loop

for my $outerkey ( keys %outerhash ) {                               # gets to the outer hash key
								     # aka the array names...
                                                                     # which hold the inner hashes
    	# print "$outerkey\n";

	for my $arrayname ( 0..scalar @{$outerhash{$outerkey}} ) {   # gets to the hash keys inside the arrays

    	# print "$arrayname\n";                                      # check what it prints
                                                                     # just the scalar counts per array
                                                                     # but since the hash key/values are elements of the arrays..
			                                             # 0..scalar gets to them

	for my $hashinsidearray ( keys %{$outerhash{$outerkey}->[$arrayname]} ) {
                                                                     
                                                                     # loops through each element of the arrays
                                                                     # aka inner hashes
                                                                   

		# 1) print $outerkey , "\n" ;
		# 2) print $hashinsidearray , "\n" ; # prints the hash keys inside the array ($period)
		# 3) print %{$outerhash{$outerkey}}[$arrayname]->{$hashinsidearray} , "\n" ;
		# 4) print "$outerkey: $hashinsidearray:  @{$outerhash{$outerkey}}[$arrayname]->{$hashinsidearray}" , "\n" ;
		# 4) print "$outerkey: $hashinsidearray:  @{$outerhash{$outerkey}}[$arrayname]->{$hashinsidearray}" , "\n" ;
		# 5) print @{$outerhash{$outerkey}}[$arrayname]->{$hashinsidearray} , "\n" ;
		# 6) print %{$outerhash{$outerkey}}[$arrayname]->{$hashinsidearray} , "\n" ;
		}
	}
}
exit ;
############
# produces #
############
# 1) 
# Baroque
# Baroque
# Classical
# Classical
# 20th Century
# 20th Century
# 20th Century
# 20th Century
# 20th Century
# 20th Century
# Romantic
# Romantic
# Romantic
# Romantic

# 2)
# number
# composer
# composer
# number
# composer
# number
# composer
# number
# number
# composer
# number
# composer
# composer
# number

# 3)
# Hayd
# 104
# 4
# Brahms
# Schubert
# 9
# 7
# Prokofiev
# Sibelius
# 7
# 9
# Vaughan Williams
# J.S. Bach
# 0

# 4)
# Classical: number:  104
# Baroque: number:  0
# Baroque: composer:  J.S. Bach
# Romantic: number:  4
# Romantic: composer:  Brahms
# Romantic: number:  9
# Romantic: composer:  Schubert
# 20th Century: composer:  Prokofiev
# 20th Century: number:  7
# 20th Century: number:  7
# 20th Century: composer:  Sibelius
# 20th Century: composer:  Vaughan Williams
# 20th Century: number:  9

# 5)
# 104
# Hayd
# Brahms
# 4
# Schubert
# 9
# J.S. Bach
# 0
# Prokofiev
# 7
# 7
# Sibelius
# 9
# Vaughan Williams

# 6)
# J.S. Bach
# 0
# Hayd
# 104
# 7
# Prokofiev
# 7
# Sibelius
# 9
# Vaughan Williams
# 4
# Brahms
# 9
# Schubert
