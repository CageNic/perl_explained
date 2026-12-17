##############################
# perl array of hashes - map #
##############################

##########################################
# using map to create an array of hashes #
##########################################

#!/usr/bin/perl
use strict ;
use warnings ;
use feature 'say' ;
use Data::Dumper ;

#!/usr/bin/perl

my @column_names = qw/color season sound/;
my @data = (
    [ qw/blue fall loud/ ],
    [ qw/red spring soft/ ],
    [ qw/orange winter pin_drop/ ],
);

foreach my $tuple ( @data ) {
    my %named_pairs
        = map { $column_names[$_] => $tuple->[$_] } 0 .. $#column_names;
}


# Map Explanation
   @column_names = qw/color season sound/;
   @data = (
      [ qw/blue fall loud/ ],
      [ qw/red spring soft/ ],
      [ qw/orange winter pin_drop/ ],
  );
  foreach my $tuple ( @data ) {
      my %named_pairs =
          map { $column_names[$_] => $tuple->[$_] } 0 .. $#column_names;
  }
# map takes a list and then uses each value from that list inside of the curly brackets
# In this case the list is the indicies of the array column_names
# in Perl arrays are 0 indexed and $# is the index of the last element of an array)
# The values from the list are available inside the curly brackets as $_.
# If we have the array @array, a given element of that array is available as $array[X] where X is the index of that element
# But, if we have a reference to an array like $tuple, I need to dereference it to get a particular element.
# There are different ways of doing this, but using -> is one of them
# So, $tuple->[X] gives me the value of element at index X in the array referenced by $tuple.
# In Perl a key/value pair is usually assigned to a hash via the "fat comma" or =>
# (You could also use a regular comma, but then you'd have to quote the key
# With the fat comma a bareword before the => is implicitly quoted.
# I also like the fat comma as, to me, it implies a direction or a relation between the key and the value
# whereas a regular comma just implies separation

# Working Through the Code
# So, in the sample code, the list would be ( 0, 1, 2 )
# and the code inside of the curly brackets would get executed for each element of the list
# In the first iteration, the value applied to $_ would be 0
# and we'd get the column name at index 0 and the value from the array referenced by $tuple at index 0
# Then again for 1 and 2.
# When we're done we have a hash whose keys are the column names
# and whose values are the corresponding column values in a given row of data.

###################################
# I could also have written it as #
###################################

  foreach my $tuple (@data) {
      my %named_pairs;
      foreach my $index ( 0 .. $#column_names ) {
          my $key = $column_names[$index];
          my $value = $tuple->[$index];
          $named_pairs{$key} = $value;
      }
  }

# but once you get used to map, it's more concise.

#################
# EXPANDED CODE #
#################

# We're not really doing anything with %named_pairs
# Maybe it would be nice to print it out?
# So, let's push references to the named pairs to an array and then dump it via JSON.

  use JSON;
  @column_names = qw/color season sound/;
  @data = (
      [ qw/blue fall loud/ ],
      [ qw/red spring soft/ ],
      [ qw/orange winter pin_drop/ ],
  );
  my @paired_data;
  foreach my $tuple ( @data ) {
      my %named_pairs
          = map { $column_names[$_] => $tuple->[$_] } 0 .. $#column_names;
      push @paired_data, \%named_pairs;
  }
  print JSON->new->utf8->pretty->encode( \@paired_data );
  exit ;
