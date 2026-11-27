
######################################################################
# perl unique count and count of how often the hash key occurs part3 #
######################################################################

By splitting each line once when reading <DATA>, you build a 2D table (an array of array references), so get_column only needs to look up $row->[$col_index] instead of re-splitting strings on every call.

Your Script Using a 2D Array (@table)

perl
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

# Build the 2D table once: each element of @table is an array reference
my @table;
while (my $line = <DATA>) {
    chomp $line;
    my @fields = split /,/, $line;
    push @table, \@fields;
}

# Extract and analyze any columns without splitting again
for my $col (0, 2) {
    my $items_ref = get_column($col, \@table);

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
Use code with caution.

How the 2D Structure Looks in Memory

Because my @fields is declared inside the while loop, Perl creates a brand-new array on every iteration, and push @table, \@fields; stores a reference to each row:
Show Code
Download diagram SVG
• $table: Row 0 (['a', 'b', 'c', ...])
• $table-> (or $table): Row 0, Column 2 ('c')
• $row_ref->[$col_index]: Inside get_column, grabs the cell at $col_index from the current row reference.
