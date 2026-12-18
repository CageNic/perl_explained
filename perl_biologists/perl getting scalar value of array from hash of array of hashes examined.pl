############################################################################
# perl getting scalar count of array from hash of array of hashes examined #
############################################################################

#!/usr/bin/perl
use strict;
use warnings;
use Data::Dump 'pp';
use feature 'say';

my $hash = {
	        data => [
	                 {
					  name => 'ABC',
					  id   => 123,
					 },
					 {
					  name => 'PQR',
					  id   => 456,
					 },
					 {
					  name => 'XYZ',
					  id   => 789
					 }
					]
		   };
		  
my $array_ref = @{$hash->{data}};

# or more explicitly...

my $arr_ref = scalar @{$hash->{data}};

say $array_ref;
say $arr_ref;

############
# produces #
############
# 3
# 3

# but this would get the inner hash not the scalar count
# not the scalar count

my $inner_array = $hash->{data};
say pp $inner_array;

############
# produces #
############
# [
#  { id => 123, name => "ABC" },
#  { id => 456, name => "PQR" },
#  { id => 789, name => "XYZ" },
# ]
