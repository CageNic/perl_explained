#######################################
# perl hash lookup as %in% R operator #
#######################################


#!/usr/bin/perl
use strict;
use warnings;

# a list not an array to get the values
my %lookup = map { $_ => 1 } qw(foo bar baz);

while ( <DATA>) {
    chomp;
    my @array = split /,/, $_, -1;
    if ($lookup{$array[2]}) {
        print "$array[0] $array[2] matches from \%lookup\n";
	# if (!$lookup{$array[2]}) {
	# print "$array[0] $array[2] does not match from \%lookup\n";
    }
}

__DATA__
1,id1,foo
2,id2,bar
3,id3,baz
4,id4,foobar
