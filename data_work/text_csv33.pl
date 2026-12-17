##################################
# perl text csv examined part 34 #
##################################

# sum all columns part1
# no modules (LIst::Util) required

# note that not using Text::CSV for the example
# the examples concentrate on the methods used to get totals
# use Text::CSV accordingly using same methods on .csv files

# in order to understand this method, it helps to review a section of Dave Cross "Learn Perl Taster"

Each array has an associated scalar variable which gives the index of the current final element of the array.
To access this variable, replace the @ at the start of the array’s name with $#’ For an array called @data, this is $#data.
Hence, our previous example could just as easily be written:
    
say $data[$#data];

Note that because array indexes start from 0, the $#array variable does not give the number of elements the array.
Its value is one less than the number of elements.
For example, in an array with only one element, the last (and only) index is 0.
So, the number of elements in an array is always given by $#array + 1.

my $number_of_elements = @data;

If this is the @data array from our previous example, then $number_of_elements will contain 4.
This gives us a nice way to add an element to our array.
If the number of elements in an array is always one more than the last index in that array,
then accessing the element at that position will give us an element that is outside of the existing array.
But Perl allows us to assign a value to this non-existent element and resizes the array for us.

$data[$number_of_elements] = 'A new value';

Our array now has a new, fifth element containing the string ‘A new value’.
And we don’t need to stop at the element just off the end of the current array.
We can assign values to any non-existent element and Perl will grow the array accordingly. So if we ran:

$data[999999] = 'Another new value';

We will suddenly have an array that contains a million elements.
All of the elements that we haven’t explicitly given values to (that’s all of them except the first five and the last one) will contain the value undef.
You can also shrink an array easily. You can write to the $#array variable and it will change the size of the array directly.



#!/usr/bin/perl
use strict ;
use warnings ;
use feature 'say' ;

####################
# getting it wrong #
####################

# foreach my $element (@array)
# why is this wrong

my @example_array = ('Bob','Ted','Alice','Dave') ;

# foreach my $x (@example_array) {
#	say $x ;
# }

############
# produces #
############
# Bob
# Ted
# Alice
# Dave

# but we need the element position...
# 0 - Bob
# 1 - Ted
# 3 - Alice
# 4 - Dave

#############################
# correct - the best method #
#############################

# foreach my $y (0..$#example_array) {
# say "$y - $example_array[$y]" ;
# }

# say $example_array[0] ;
# say $#example_array ;

############
# produces #
############
# 0 - Bob
# 1 - Ted
# 2 - Alice
# 3 - Dave

# or...

###############################
# getting it wrong - of sorts #
###############################

# not quite - as using scalar on an array counts the elements from 1 - misses the first element (i.e. 0 - Bob)
# and we have set $x = 0, so if scalar counts array from 1, and $x = 0
# $x will always be 1 less than the amount of element if <= scalar @array
# and there will always be a missing $x

# for (my $z = 0 ; $z <= scalar @example_array; $z++) {
#	say "$z - $example_array[$z]" ;
# }

############
# produces #
############
# 0 - Bob
# 1 - Ted
# 2 - Alice
# 3 - Dave
# 4 -        # all array elements accounted for - but extra $x (<=@array)

# compensating for that...

################################
# getting it correct - a cheat #
################################

# setting $z < scalar @array

for (my $z = 0 ; $z < scalar @example_array; $z++) {
	say "$z - $example_array[$z]" ;
	}
	
# 0 - Bob
# 1 - Ted
# 2 - Alice
# 3 - Dave

###################
# the full method #
###################

# so we can make use of 2 arrays

# my @sum is an empty array
# it is declared to hold the positions (index) of @array (not the actual elements in @array)

# @array holds the split contents of __DATA__

# in the foreach loop
# each position of @array (0,1,2,3) is utilized
# it starts at 0 for each column ($array[$i] aka $array[0] $array[1] $array[2] $array[3])

# so we get (first column example)

# 0 + 1   (1st line) = 1
# 1 + 4   (2nd line) = 5
# 5 + 7   (3rd line) = 12
# 12 + 10 (4t line_  = 24 

# so @sum contains 24

# so we get (second column example)

# 0  + 2   (1st line) = 2
# 2  + 5   (2nd line) = 7
# 7  + 8   (3rd line) = 15
# 15 + 11 (4th line_  = 26

# so @sum contains 24,26
 

my @sum ;
while (<DATA>) {
	chomp ;
	my @array = split (/,/,$_) ;
	foreach my $i (0..$#array) {
		$sum[$i] += $array[$i] ;
	} 
}
close DATA ;
say join (",",@sum) ;
exit ;

############
# produces #
############
22,26,30


__DATA__
1,2,3
4,5,6
7,8,9
10,11,12