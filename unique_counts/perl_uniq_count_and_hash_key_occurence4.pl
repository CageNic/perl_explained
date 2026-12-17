######################################################################
# perl unique count and count of how often the hash key occurs part4 #
######################################################################

# using this so that it is for all columns and not just columns 0, 2
# for my $col (0 .. $#{$table[0]}) {

#!/usr/bin/perl
use strict;
use warnings;

sub get_column {
    my ($col_index, $table_ref) = @_;
    my @col_items;
    foreach my $row_ref (@$table_ref) {
        push @col_items, $row_ref->[$col_index];
    }
    return \@col_items;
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

# Read __DATA__ once and build a 2D table (array of array references)
my @table;
while (my $line = <DATA>) {
    chomp $line;
    next unless length $line;    # Skip blank lines
    my @fields = split /,/, $line;
    push @table, \@fields;
}

# Loop automatically over every column index (0 .. 6) based on row 0
if (@table) {
    for my $col (0 .. $#{$table[0]}) {
        my $items_ref = get_column($col, \@table);

        print "=== Column $col ===\n";
        print "Unique items: ", unique_counter($items_ref), "\n";

        my %freq = counter_per_item($items_ref);
        foreach my $key (sort keys %freq) {
            print "$key - frequency of occurrence: $freq{$key}\n";
        }
        print "\n";
    }
}

__DATA__
a,b,c,d,e,f,g
a,b,c,d,e,f,g
g,f,e,d,c,b,a
g,f,e,d,c,b,a


# $#{$table[0]}: Dynamically finds the last column index (6) from row 0 so all 7 columns (0 through 6) are processed without hardcoding column numbers.
# next unless length $line; & if (@table): Safely guards against blank lines or an empty __DATA__ block so $table[0] is guaranteed to exist before inspecting its length.
