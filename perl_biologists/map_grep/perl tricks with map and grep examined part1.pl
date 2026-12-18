##############################
# perl tricks with map part1 #
##############################

############################ 
# example 1 - map and grep #
############################

#!/usr/bin/perl
use strict;
use warnings;
use Data::Dump 'pp';
use feature 'say';

my %fruits = (
              banana => {
                         color => 'yellow',
                         price => 0.79,
                         grams => 200
                        },
              cherry => {
                         color => 'red',
                         price => 0.02,
                         grams => 10
                        },
              orange => {
                         color => 'orange',
                         price => 1.00,
                         grams => 225
                        }
             );

my %red_fruits = map { $_ => $fruits{$_} }
                   grep { $fruits{$_}->{color} eq 'red' }
                     keys(%fruits);
                     
say pp (\%red_fruits);
say '';

############
# produces #
############
# { cherry => { color => "red", grams => 10, price => 0.02 } }

###########################
# getting has values only #
###########################

my @prices = map { $fruits{$_}->{price} } keys(%fruits);
my @colors = map { $fruits{$_}->{color} } keys(%fruits);
my @grams  = map { $fruits{$_}->{grams} } keys(%fruits);

say pp (\@prices , \@colors , \@grams);

############
# produces #
############

([0.79, 1, 0.02], ["yellow", "orange", "red"], [200, 225, 10])

#############################################################
# sorting directly on hash of hashes                        #
# print each fruit's name sorted by price lowest to highest #
#############################################################

foreach( sort { $fruits{$a}->{price} <=> $fruits{$b}->{price}} keys(%fruits) ) {
  say "$_ $fruits{$_}->{price}";
}

############
# produces #
############
cherry 0.02
banana 0.79
orange 1

#######################################################################
# example 2 - transform hash of hashes to array of hashes - using map #
#######################################################################

######################################################
# not quite right - captures outer key / inner value #
# doesn't map inner key value only                   #
######################################################

my @AoH = map { $fruits{$_} => $fruits{$_}->{color} } keys(%fruits);

say pp (\@AoH);

############
# produces #
############

[
 { color => "red", grams => 10, price => 0.02 },
  "red",
 { color => "orange", grams => 225, price => 1 },
  "orange",
 { color => "yellow", grams => 200, price => 0.79 },
  "yellow",
]

##############################################################
# this works - don't use the => to get key and value mapping #
##############################################################

@AoH = map { $fruits{$_} } keys ( %fruits );

say pp (\@AoH);

############
# produces #
############
[
  { color => "orange", grams => 225, price => 1 },
  { color => "red", grams => 10, price => 0.02 },
  { color => "yellow", grams => 200, price => 0.79 },
]
