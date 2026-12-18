#####################################################################################
# perl complex data structures cheat sheet examined - array of arrsys part13        #
#####################################################################################

# creating an index (extra column) for array of arrays
# using map to print the entire array (with the addded index column)

#!/usr/bin/perl
use warnings;
use strict;
use feature 'say';
use utf8;

binmode *STDOUT, ':encoding(UTF-8)';

my @arrays = ([qw[ I L O V E Y O U ]],
              [qw[ 2 4 0 3 2 0 1 9 ]],
              [qw[ ! ? £ $ % ^ & * ]]);
              
# get the indices of the first array (in the array)
             
for my $i (0 .. $#{ $arrays[0] }) {
    say join ' ', $i ;
}
# 0
# 1
# 2
# 3
# 4
# 5
# 6
# 7


for my $i (0 .. $#{ $arrays[0] }) {
    say join ' ', $i, map $_->[$i], @arrays;
}

############
# produces #
############
# 0 I 2 !
# 1 L 4 ?
# 2 O 0 £
# 3 V 3 $
# 4 E 2 %
# 5 Y 0 ^
# 6 O 1 &
# 7 U 9 *
