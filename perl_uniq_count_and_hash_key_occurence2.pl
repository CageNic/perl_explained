


#!/usr/bin/perl
use strict;
use warnings;

sub get_column {
    my ($col_index, @lines) = @_;
    my @col_items;
    foreach my $line (@lines) {
        my @array = split /,/, $line;
        push @col_items, $array[$col_index];
    }
    return @col_items;
}

sub unique_counter {
    my @array = @_;
    my %counts;
    $counts{$_}++ foreach @array;
    my $unique = scalar(keys %counts);
    return $unique ? $unique : "nothing found";
}

sub counter_per_item {
    my @array = @_;
    my %counts;
    $counts{$_}++ foreach @array;
    return %counts;
}

# Read all lines from __DATA__ once
chomp(my @lines = <DATA>);

# Now reuse get_column for any column index (0, 2, etc.)
for my $col (0, 2) {
    my @items = get_column($col, @lines);

    print "=== Column $col ===\n";
    print "Unique items: ", unique_counter(@items), "\n";

    my %freq = counter_per_item(@items);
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
Use code with caution.

How get_column works

1. my ($col_index, @lines) = @_; grabs the first argument as the column number (0 or 2) and puts the rest of the arguments into @lines.
2. push @col_items, $array[$col_index]; dynamically picks the column you requested instead of hardcoding 2.
3. chomp(my @lines = <DATA>); reads all lines into memory up front so get_column can inspect column 0, column 2, or all columns (0 .. 6) without <DATA> running out of lines after the first pass.
Would you like to:
• Run this automatically across all columns without hardcoding (0, 2)?
• Use array references (\@lines) instead of copying @lines on each subroutine call for better efficiency on larger files?
