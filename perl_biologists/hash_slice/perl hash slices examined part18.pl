####################################
# perl hash slices examined part18 #
####################################

#!/usr/bin/perl
use strict ;
use warnings ;
use Data::Dumper ;
use feature 'say' ;

my @array = ('foo','bar','baz');
my @match = ('foo_1','bar_1','baz_1') ;
my $string = "foo_2,bar_2,baz_2" ;

my %hash ;
@hash{@array} = @match ;

my %hashy ;
@hashy{@match} = split (/,/,$string) ;

my %hash_hash ;
my ($foo,$bar,$baz) = @array ;
@hash_hash{$foo,$bar,$baz} = @match ;

my $array_ref = \@match ;
my $hash_ref ;

@{$hash_ref}{@array} = @{$array_ref} ;

my %hashy_hash ;
@hashy_hash{$foo,$bar,$baz} = split (/,/,$string) ;
	
say Dumper (\%hash,\%hashy,\%hash_hash,\%hashy_hash,$hash_ref) ;
exit ;
############
# produces #
############
$VAR1 = {
          'bar' => 'bar_1',
          'baz' => 'baz_1',
          'foo' => 'foo_1'
        };
$VAR2 = {
          'foo_1' => 'foo_2',
          'bar_1' => 'bar_2',
          'baz_1' => 'baz_2'
        };
$VAR3 = {
          'foo' => 'foo_1',
          'bar' => 'bar_1',
          'baz' => 'baz_1'
        };
$VAR4 = {
          'bar' => 'bar_2',
          'baz' => 'baz_2',
          'foo' => 'foo_2'
        };
$VAR5 = {
          'foo' => 'foo_1',
          'bar' => 'bar_1',
          'baz' => 'baz_1'
        };

