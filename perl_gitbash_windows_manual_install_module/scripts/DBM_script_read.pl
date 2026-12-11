#!/usr/bin/env perl
use strict;
use warnings;
use lib 'lib';
use DBM::Deep;
use Data::Dumper;

my $file = "foo.db";

my $db = DBM::Deep->new(
    file => $file,
    mode => 'r',    # read-only so inspecting doesn't modify the file
);


# to bring the whole hash into memory with data dumper, need to use ->export
# if not used with data dumper it prints this

# print Dumper($db);
#
# $VAR1 = bless( {
#                 'key' => 'value'
#               }, 'DBM::Deep::Hash' );

print Dumper($db->export);

# $VAR1 = {
#          'key' => 'value'
#        };

# alternatively... a while loop

while ( my ( $k, $v ) = each %$db ) {
    print "$k\t", ( defined $v ? $v : 'undef' ), "\n";
}

exit;

