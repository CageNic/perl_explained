##################################################################################################
# perl map function examined - creating arrays and hashes - transforming data structures - part5 #
##################################################################################################

#########################################################
# creating array of hashes from hash of array of hashes #
#########################################################

######################################
# from an decoded api json structure #
######################################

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
		   
###################################################################		   
# create the array of hashes - getting it wrong - no need for map #
###################################################################
  					  
# getting it wrong
# this is a scalar count of the array inside 'data'

# it's equivalent to...

# my $array_ref = scalar @{$hash->{data}}

my $array_ref = @{$hash->{data}};

say $array_ref;

############
# produces #
############
# 3

# do not de-reference to get a reference

#####################################################################		   
# create the array of hashes - getting it correct - no need for map #
#####################################################################

# note that $hash->{data} is the inner array of $hash

$array_ref = $hash->{data};

say pp $hash->{data};

say pp ($array_ref);

############
# produces #
############
# [
#  { id => 123, name => "ABC" },
#  { id => 456, name => "PQR" },
#  { id => 789, name => "XYZ" },
# ]

# [
#  { id => 123, name => "ABC" },
#  { id => 456, name => "PQR" },
#  { id => 789, name => "XYZ" },
# ]

###############################################################
# create the array of hashes - getting it correct - using map #
###############################################################

#######################
# mapping to an array #
#######################

# note that @{$hash->{data}} contains the entire inner hash - keys and values
# therefore no need to use the syntax of...

# map { $_ => $hash{$_} } keys %hash

my @aoh = map { 
	           {
			     'name' => $_->{name} ,
	             'id'   => $_->{id}
			   }
	          } @{$hash->{data}};
say pp (\@aoh);

############
# produces #
############
# [
#  { id => 123, name => "ABC" },
#  { id => 456, name => "PQR" },
#  { id => 789, name => "XYZ" },
# ]


