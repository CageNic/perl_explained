##############################################################################
# perl complex data structures cheat sheet examined - array of hashes part17 #
##############################################################################

# hash of array of hashes - with hash of array incorporated

# getting individual elements

# getting direct access in for loop - compare this to part16
# where we used 2 foreach loops to get to the inner data...

# foreach my $key (keys %{$hoaoh}) {
# foreach my $array_key ( @{$hoaoh->{$key}} ) {

# here we use @{$hoaoh}
# note that in this data structure, there is more than one outer key
# and using this @{$hoaoh} method... we need to declare which outer key to loop over
# whereas in an API return, there would usually only be one outer key...and declaring it would loop over the whole data structure
# see lastfm etc.

# see part18 for a workaround on this - using a slice

#/usr/lib/perl
use strict;
use warnings;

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

print "name from first hash - $hoaoh->{first}->[0]->{a}","\n";
print "\n";
print "names from first array in hash - @{$hoaoh->{first}->[0]->{b}}","\n";
print "\n";
print "first name from first array in hash - @{$hoaoh->{first}->[0]->{b}}[0]","\n";
print "\n";

##############################################################################
# not @{$hoaoh->{first}->[0]->{b}}->[0] or @{$hoaoh->{first}->[0]->{b}->[0]} #
##############################################################################


##########################################
# direct loop on hash of array of hashes #
##########################################

################################################
# getting at the internal array of hashes with #
# @{$data->{first}                             #
################################################

########################################
# then specifying the 'first' hash key #
########################################

for ( @{$hoaoh->{first}} ) {
   print $_->{a},"\n";
   print "@{$_->{b}}","\n"; # needs to be enclosed in "" or doesn't space out the array elements
}

############
# produces #
############
# name from first hash - 1

# names from first array in hash - hello there

# first name from first array in hash - hello

# 1
# hello there
# 5
# hi there
