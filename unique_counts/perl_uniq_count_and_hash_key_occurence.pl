################################################################
# perl unique count and count of how often the hash key occurs #
################################################################

#!/usr/bin/perl
use strict;
use warnings;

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

my @col_items;

while (my $line = <DATA>) {
    chomp $line;
    my @array = split /,/, $line;
    push @col_items, $array[2];
}

print "Unique items in col 3: ", unique_counter(@col_items), "\n";

my %freq = counter_per_item(@col_items);
foreach my $key (sort keys %freq) {
    print "$key - frequency of occurrence: $freq{$key}\n";
}

__DATA__
a,b,c,d,e,f,g
a,b,c,d,e,f,g
g,f,e,d,c,b,a
g,f,e,d,c,b,a

# Output
# Unique items in col 3: 2
# c - frequency of occurrence: 2
# e - frequency of occurrence: 2
