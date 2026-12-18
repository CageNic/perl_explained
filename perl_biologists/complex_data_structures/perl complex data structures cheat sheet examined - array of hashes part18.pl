##############################################################################
# perl complex data structures cheat sheet examined - array of hashes part18 #
##############################################################################

########################################################################################################
# using a slice on a data structure where there is more than one outer hash key to the array of hashes #
########################################################################################################

# lets compare 2 data structures

# one from an API - where there is only one outer hash key (hash of hash of array of hashes)
# an extra hash key before the array of hashes, compared to the hash of array of hashes

# the other - with multiple outer keys - (hash of array of hashes)
# immediate array of hashes belonging to an outer hash key

#####################################################################################################################
# we can get immediate access to 'artist' - which is the array of hashes inisde the hash of hash of array of hashes #
#####################################################################################################################

#/usr/lib/perl
use strict;
use warnings;

my $hohoaoh = {
              'weeklyartistchart' => {
                                      'artist' => [
                                                   {
                                                    'playcount' => '7',
                                                    'rank' => '1',
                                                    'url' => 'https://www.last.fm/music/Nine+Inch+Nails',
                                                    'name' => 'Nine Inch Nails',
                                                    'mbid' => 'b7ffd2af-418f-4be2-bdd1-22f8b48613da'
                                                   },
                                                   {
                                                    'playcount' => '8',
                                                    'rank' => '2',
                                                    'name' => 'Nirvana'
                                                   }
                                                  ]
                                    }
              };
      
foreach my $element ( @{$hohoaoh->{weeklyartistchart}->{artist}} ) {
 print $element->{'name'},"\n";
}

print "\n";

my $hoaoh = {
             'first' => [
                         {
                          a => 1,
                          b => ['hello','there'],
                          c => 4
                         },
                         {
                          a => 5,
                          b => ['hi','there'],
                          c => 8
                          },
                         ],
             'second' => [
                          {
                           a => 9,
                           b => ['howdy','partner'],
                           c => 12
                          },
                         {
                          a => 13,
                          b => ['good','day'],
                          c => 14
                          }
                         ]
             } ;
             
# but unlike part17 where we declared an individual outer key
# having more than one outer key in a hash of array of hashes
# we can use a slice to get multiple outer keys
# it means using 2 foreach loops
# but looks neat

###################
# instead of this #
###################
 
# for ( @{$hoaoh->{first}} ) {
#   print $_->{a},"\n";
#   print "@{$_->{b}}","\n";

###################
# we can use this #
###################

my @slice = ('first','second');
foreach my $element (@slice) {
 foreach ( @{$hoaoh->{$element}} ) {
  print "$_->{a} ";
  print "@{$_->{b}}","\n";
 }
}
############
# produces #
############
# Nine Inch Nails
# Nirvana

# 1 hello there
# 5 hi there
# 9 howdy partner
# 13 good day
