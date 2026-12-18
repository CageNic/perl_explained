#####################################################################################
# perl complex data structures cheat sheet examined - array of arrsys part13b       #
#####################################################################################

#!/usr/bin/perl
use warnings;
use strict;
use feature 'say';
use utf8;

binmode *STDOUT, ':encoding(UTF-8)';

my @arrays = ([qw[ I L O V E Y O U ]],
              [qw[ 2 4 0 3 2 0 1 9 ]],
              [qw[ ! ? £ $ % ^ & * ]]);

###############################################################################
# from part 13 - which is printing a transposed output of the array of arrays #
###############################################################################

# note part 13 uses - join
# not copied that over to part 13b
# although it makes the columns in the print statement neater
# it's not essential
# it's map that creates the loop to @arrays

#####################################################              
# get the indices of the first array (in the array) #
#####################################################
             
for my $i (0 .. $#{ $arrays[0] }) {
    say join ' ', $i ;
}

#########################################
# get everything in a transposed output #
#########################################

for my $i (0 .. $#{ $arrays[0] }) {
    say map { "$i $_->[$i]" } @arrays;
	}
	
# 0
# 1
# 2
# 3
# 4
# 5
# 6
# 7

# 0 I 0 2 0 !
# 1 L 1 4 1 ?
# 2 O 2 0 2 £
# 3 V 3 3 3 $
# 4 E 4 2 4 %
# 5 Y 5 0 5 ^
# 6 O 6 1 6 &
# 7 U 7 9 7 *

#################################################
# part 13b - tricks in printing array of arrays #
#################################################

#####################################################
# print array of arrays in entirety                 #
# quoted @{$_} @{$x} for spacing in print statement #
#####################################################

print "@{$_}", "\n" foreach ( @arrays );

# or...

foreach my $x (@arrays) {
	print "@{$x}" , "\n";
}

print "\n";
############
# produces #
############
# I L O V E Y O U
# 2 4 0 3 2 0 1 9
# ! ? £ $ % ^ & *

#######################################
# print the 1st element of each array #
#######################################

foreach my $x (@arrays) {
	print "$x->[0]" , "\n";
}
############
# produces #
############
# I
# 2
# !

#########################################################
# no need for a loop                                    #
# print a single element = first element in first array #
#########################################################

print $arrays[0]->[0] , "\n";
# or...
print $arrays[0][0] , "\n";
############
# produces #
############
# I

#######################
# no need for a loop  #
# print the first row #
#######################

# quoted for spacing in print statement

print "@{$arrays[0]}" , "\n";
############
# produces #
############
# I L O V E Y O U



