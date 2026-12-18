##############################################################################
# perl complex data structures cheat sheet examined - array of hashes part25 #
##############################################################################

############################################################
# push the reference of the hash $_ or \%$_ to a new array #
# this is the hash dereferenced %$_ so doesn't work        #
############################################################

#!/usr/bin/perl
use strict;
use warnings;
use Data::Dump 'pp';

my $AoH = [
           {
            key1 => 'data1',
            key2 => 'data2',
           },
           {
            key3 => 'data3',
            key4 => 'data4',
           }
          ];

my @add;          
foreach (@{$AoH}) {
 print pp ($_);
}
############
# produces #
############
{ key1 => "data1", key2 => "data2" }{ key3 => "data3", key4 => "data4" }


foreach (@{$AoH}) {
print pp (%$_);
}
############
# produces #
############
("key1", "data1", "key2", "data2")("key3", "data3", "key4", "data4")


foreach (@{$AoH}) {
print pp (\%$_);
} 
############
# produces #
############
{ key1 => "data1", key2 => "data2" }{ key3 => "data3", key4 => "data4" }


##################################### 
# since we have to push a reference #
# both these methods work           #
#####################################
 
foreach (@{$AoH}) {
  push (@add,$_);	
}

foreach (@{$AoH}) {
  push (@add,\%$_);
}

print pp (\@add);
############
# produces #
############
[
  { key1 => "data1", key2 => "data2" },
  { key3 => "data3", key4 => "data4" },
]

###############################
# this doesn't work with push #
###############################
foreach (@{$AoH}) {
  push (@add,%$_);	
}

