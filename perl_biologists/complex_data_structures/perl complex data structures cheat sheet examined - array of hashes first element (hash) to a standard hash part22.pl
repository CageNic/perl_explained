######################################################################################################################
# perl complex data structures cheat sheet examined - array of hashes first element (hash) to a standard hash part22 #
######################################################################################################################

##########################################################
# assign name => Bob, age => 21, gender => male to %hash #
##########################################################

#!/usr/bin/perl
use strict;
use warnings;
use Data::Dumper 'Dumper';
use feature 'say';

my $AoH = [
{
 name => 'Bob',
 age  => 21,
 gender => 'male'
},
{
 name => 'Jane',
 age  => 22,
 gender => 'female'
}
 ];
 
# get the first element of $AoH to %hash
# i.e. name => bob, age => 21, gender => male

 my %hash = %{$AoH->[0]};
 
foreach (keys %hash) {
	say "$_ $hash{$_}";
}
############
# produces #
############
# name Bob
# age 21
# gender male


# needs print format
say map { $_ , $hash{$_} } keys %hash;

############
# produces #
############
# gendermaleage21nameBob

# needs print format
# say will format it all then produce the newline
say map { "$_ \t  $hash{$_}" } keys %hash;
############
# produces #
############
# age 	  21gender 	  malename 	  Bob


# add a newline in the " "
# to get each key value on a new line
say map { "$_ \t  $hash{$_}\n" } keys %hash;
############
# produces #
############
# age 	  21
# gender 	  male
# name 	  Bob

