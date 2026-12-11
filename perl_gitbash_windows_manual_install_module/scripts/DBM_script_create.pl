#!/usr/bin/perl
use strict;
use warnings;
use lib 'lib';
use DBM::Deep;

my $db = DBM::Deep->new( "foo.db" );
$db->{key} = 'value';

exit;