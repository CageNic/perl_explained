##################################################################################################
# perl map function examined - creating arrays and hashes - transforming data structures - part2 #
##################################################################################################

######################################################################################
# an alternate method to create a hash of hashes from an array of hashes (reference) #
# note... de-reference the reference with map just as would in a foreach loop        #
######################################################################################

#!/usr/bin/perl
use strict;
use warnings;
use Data::Dump qw(pp);

my $aoh_ref = [
            {
            'firstname' => ' InReach',
            'companyid' => 1042,
            'type' => 'client',
            'lastname' => 'IT Solutions',
            'id' => 1498,
            'companyname' => 'InReach IT Solutions'
            },
            {
            'firstname' => ' Neil',
            'companyid' => 1589,
            'type' => 'client',
            'lastname' => 'Ssmith',
            'id' => 3132,
            'companyname' => 'White Staffing Management'
            },
            {
            'firstname' => 'Zeeshan',
            'companyid' => 1867,
            'type' => 'client',
            'lastname' => 'Jones',
            'id' => 4174,
            'companyname' => 'Staff247'
            }
          ];

# use map to create the hash of hashes from array of hashes (reference)
# de-reference $aoh_ref to @$aoh_ref

my %lookup = map { $_->{id} => $_ } @$aoh_ref;

# print to check data structure 
# print pp (\%lookup);

print "\n";

# checck if the key (or keys)... arguments exist in the data
 
die "script $0 needs an \@ARGV to lookup" if not @ARGV;
foreach my $id (@ARGV) {
    
    # if $id is defined as a hash value
    if (defined $lookup{$id}) {
      print pp ($lookup{$id});
  }
    else {
      # if $id from the command line @ARGV is not defined as a hash value
      # don't use $hash{$id} in the else condition - that's a hash value that's already been checked in the if condiiton
      # $id represents what's been typed on the command line as an id to search for
      # that is what's required 
      print "$id is not defined as an id key value" , "\n";
      }
    print "\n";
}

# usage... perl scriptname.pl 3132 non-existentid

# {
#  companyid => 1589,
#  companyname => "White Staffing Management",
#  firstname => " Neil",
#  id => 3132,
#  lastname => "Ssmith",
#  type => "client",
# }
# non-existentid is not defined as an id key value


############
# produces #
############

