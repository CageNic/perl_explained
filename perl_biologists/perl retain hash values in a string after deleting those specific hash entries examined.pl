###########################################################################################
# perl retain hash values in a string after deleting those specific hash entries examined #
###########################################################################################

# the string holds the values even after deleting the hash entries
# but when printing the hash again - they are not retained in the hash

# using join function to use the word ", and " between each element (book) of the hash of arrays

#!/usr/bin/perl
use strict;
use warnings;
use Data::Dumper qw (Dumper);
use feature 'say';

my %hash = (
name   => 'Bob',
age    => 21,
gender => 'male',
books  => ['The Jungle Book', 'Tarzan', 'War of the Worlds']
);

say Dumper (\%hash);
############
# produces #
############
# $VAR1 = {
#          'age' => 21,
#          'name' => 'Bob',
#          'gender' => 'male',
#          'books' => [
#                       'The Jungle Book',
#                       'Tarzan',
#                       'War of the Worlds'
#                     ]
#        };

my $sentence = "My name is $hash{name}. My age is $hash{age}. My gender is $hash{gender}. I read; ".
join (", and " ,  @{$hash{books}} );

say $sentence;
############
# produces #
############
# My name is Bob. My age is 21. My gender is male. I read; The Jungle Book, and Tarzan, and War of the Worlds

delete $hash{name};
delete $hash{age};
delete $hash{books};

say $sentence;
############
# produces #
############
# even after deleting $hash{name} $hash{age} and $hash{books}

# My name is Bob. My age is 21. My gender is male. I read; The Jungle Book, and Tarzan, and War of the Worlds

say Dumper (\%hash);
############
# produces #
############
# although still in $sentence - %hash does not contain $hash{name} $hash{age} or $hash{books}

# $VAR1 = {
#           'gender' => 'male'
#         };

