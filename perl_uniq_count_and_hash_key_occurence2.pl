
######################################################################
# perl unique count and count of how often the hash key occurs part2 #
######################################################################

##############################################################################
# creating a subroutine that can feed the counter subroutines for occurences #
###############################################################################

# note that __Data__ is read with chomp(my @lines = <DATA>);
# note that this uses the for on 0, 2 to specify these columns

# for my $col (0, 2) {
 #   my $items_ref = get_column($col, \@lines);

#!/usr/bin/perl
use strict;
use warnings;

sub get_column {
    my ($col_index, $lines_ref) = @_;
    my @col_items;
    foreach my $line (@$lines_ref) {    # Dereference with @$lines_ref
        my @array = split /,/, $line;
        push @col_items, $array[$col_index];
    }
    return \@col_items;                 # Return a reference to the new array
}

sub unique_counter {
    my ($array_ref) = @_;
    my %counts;
    $counts{$_}++ foreach @$array_ref;
    my $unique = scalar(keys %counts);
    return $unique ? $unique : "nothing found";
}

sub counter_per_item {
    my ($array_ref) = @_;
    my %counts;
    $counts{$_}++ foreach @$array_ref;
    return %counts;
}

chomp(my @lines = <DATA>);

for my $col (0, 2) {
    my $items_ref = get_column($col, \@lines);

    print "=== Column $col ===\n";
    print "Unique items: ", unique_counter($items_ref), "\n";

    my %freq = counter_per_item($items_ref);
    foreach my $key (sort keys %freq) {
        print "$key - frequency of occurrence: $freq{$key}\n";
    }
    print "\n";
}

__DATA__
a,b,c,d,e,f,g
a,b,c,d,e,f,g
g,f,e,d,c,b,a
g,f,e,d,c,b,a


# the reference operators

# \@lines (Create a reference): The backslash creates a scalar pointer to @lines so it fits neatly into a single scalar argument ($lines_ref).
# @$lines_ref (Dereference back to an array): Putting @ in front of $lines_ref tells Perl "treat this pointer as the full array again" so foreach can loop over it.
# $lines_ref-> (Access a single element): Instead of $lines, you use the arrow operator (->) to grab one item from an array reference.


