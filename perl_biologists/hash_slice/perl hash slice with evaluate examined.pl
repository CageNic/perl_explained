##########################################
# perl hash slice with evaluate examined #
##########################################

#!/usr/bin/perl
use strict;
use warnings;
use Data::Dumper;

my %hash;

my @keys   = qw(key1 key2 key3 key4);
my @values = qw(val1 val2 val3);

eval {
@hash{@keys} = @values;
};
if ($@) {
	warn "Slice gone wrong";
 }
 else {
	 print Dumper (\%hash);
 }
 
############
# produces #
############
# $VAR1 = {
#          'key3' => 'val3',
#          'key4' => 'undef',
#          'key1' => 'val1',
#          'key2' => 'val2'
#        };



