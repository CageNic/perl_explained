##############################################################################
# perl complex data structures cheat sheet examined - array of hashes part23 #
############################################################################## 

###################################################
# get the keys / values directly with map and %$_ #
###################################################

#!/usr/bin/perl
use strict;
use warnings;
use feature 'say';

my $aoh = [
	{
 key1 => 'hello',
 key2 => 'ciao',
 key3 => 'bonjour',
 key4 => 'ola'
 }
];

my @keys = map { keys %$_ } (@{$aoh});
say join (" " ,  @keys);

my @values = map { values %$_ } (@{$aoh});
say join (" " , @values);
