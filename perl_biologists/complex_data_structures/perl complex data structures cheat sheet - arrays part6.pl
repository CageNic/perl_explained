###########################################################
# perl complex data structures cheat sheet - arrays part6 #
###########################################################

# shifting off the elements to empty the array

####################################
# perl using a while loop on array #
# instead of foreach loop          #
####################################

# a while loop in itself is better as it reads each element one-by-one
# rather than a for / foreach loop which reads the whole  list in memory
# before it starts processing
# shifting the elements off, optimizes memory

#! /usr/bin/perl
use strict ;
use warnings ;

###############################################
# best method using shift - empties the array #
###############################################

# each element is shifted off as the elements are looped over one-by-one
# therefore the array is emptied - and no longer held in memory
# works even if array element is undefined

my @array = qw(foo bar baz foobar) ;

while (@array) {
	my $item = shift (@array) ;
	print $item , "\n" ;
	}
	
print "\n\n" ;

# test to see what is in array
if (@array) {
	print "\@array is not empty" , "\n" ;
}
else {
	print "\@array is empty" , "\n" ;
}

print "\n\n" ;

################################################################
# alternate method - using the index like a for / foreach loop #
# but not using shift means the array is not emptied           #
################################################################

my @new_array = qw(London Glasgow Cardiff Belfast) ;

my $i=0 ;
while ($i<=$#new_array) {
    print $new_array[$i] , "\n";
    $i++ ;
}

print "\n\n" ;

# test to see what is in array
if (@new_array) {
	print "\@new_array is not empty" , "\n" ;
}
else {
	print "\@new_array is empty" , "\n" ;
}
############
# produces #
############
# foo
# bar
# baz
# foobar

# @array is empty


# London
# Glasgow
# Cardiff
# Belfast

# @new_array is not empty
