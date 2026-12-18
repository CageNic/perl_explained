############################################################################################################################
# perl complex data structures cheat sheet examined - array of arrays to hash of hash of arrays with hash of hashes part21 #
############################################################################################################################

# taken from Geek Uni Topic 6 Question 9

######################
# using a subroutine #
######################

##############
# my version #
##############

#!/usr/bin/perl

use strict;
use warnings;
use Data::Dump 'pp';
use feature 'say';

# subroutine to convert array of arrays
# to arbitrary data structure...
# hash of hash of arrays
# with hash of hashes incorporated

sub isbn_catalog {
  my $complex_struct = {};
  my ($AoA) = @_;
  foreach (@$AoA) {
     my $outer_key = @$_[1];
     # test - say $outer_key;
     # slice the array reference of @$_ with $#$_
     # rather than non referenced array - #$_
     my @author_slice = @$_[3..$#$_];
     # test - say "@author_slice";

       #######################
       # build the structure #
       #######################

       $complex_struct->{$outer_key}->{authors} = \@author_slice;
       $complex_struct->{$outer_key}->{publication_year} = @$_[0];
       $complex_struct->{$outer_key}->{title} = @$_[2];
  }
       return $complex_struct;

}

my $rh_catalog = isbn_catalog([
    ['1998', '978-0-8001-0215-9', 'Glory', 'Freddie Fields', 'P.K. Fields', 'Pieter Jan Brugge'],
    ['1998', '978-0-8001-2901-9','The Whole Town\'s Talking', 'Joseph H. August','John Ford']
])
;

say pp($rh_catalog);

###################
# teacher version #
###################

#!/usr/bin/perl

use strict;
use warnings;
use Data::Dump 'pp';
use feature 'say';

sub isbn_catalog {
    my $ra_catalog = shift;
   
    my %isbn_catalog;
   
    foreach my $ra_row (@$ra_catalog) {
        my @row = @$ra_row;
       
        $isbn_catalog{$row[1]} = {
            publication_year => $row[0],
            title            => $row[2],
            authors          => [@row[3..$#row]],
        };
    } 
   
   return \%isbn_catalog;
}

my $rh_catalog = isbn_catalog([
    ['1998', '978-0-8001-0215-9', 'Glory', 'Freddie Fields', 'P.K. Fields', 'Pieter Jan Brugge'],
    ['1998', '978-0-8001-2901-9','The Whole Town\'s Talking', 'Joseph H. August','John Ford']
])
;

say pp($rh_catalog);

############
# produces #
############
{
    "978-0-8001-0215-9" => {
        authors => ["Freddie Fields", "P.K. Fields", "Pieter Jan Brugge"],
        publication_year => 1998,
        title => "Glory",
    },
    "978-0-8001-2901-9" => {
        authors => ["Joseph H. August", "John Ford"],
        publication_year => 1998,
        title => "The Whole Town's Talking",
    },
}

