####################################################
# perl join map split in while loop examined part2 #
####################################################

# demonstrating how the join function needs to be used if mapping to a string

# the split function negates the need for an array to be used
#!/usr/bin/perl
use strict;
use warnings;
use feature 'say';

while (<DATA>) {
 chomp;

 # read from right to left
 my $string = join ( '|' , map { $_ } split (/,/,$_) );
 say $string;
}
 
############
# produces #
############
# 1|foo|dave
# 2|bar|mike
# 3|baz|jim
# 4|foobar|jane

####################################################
# if you don't use join - it acts as scalar @array #
# to get the number of elements of the array       #
####################################################


# acts like scalar on an array
# uc $_ is not upper casing $
# map is not being used
_
# my $string =  map { uc ($_) } (split /,/,$_) ;
# say $string;

# acts like scalar on an array

# my $string = (split /,/,$_) ;
# say $string;

__DATA__
1,foo,dave
2,bar,mike
3,baz,jim
4,foobar,jane
