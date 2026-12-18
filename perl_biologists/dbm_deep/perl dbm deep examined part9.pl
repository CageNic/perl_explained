####################
# DBM::Deep part 9 #
####################

#!/usr/bin/perl
use strict ;
use warnings ;
use DBM::Deep ;
use Data::Dumper ;
use feature 'say' ;

########################################################################
# compare 2 hashes (tied to files) as per comparing 2 hashes in memory #
########################################################################

my $hash1 = DBM::Deep->new({file => "foo.db"}) ;
$hash1 = {
          'key1' => 'value1' ,
          'key2' => 'value2'
         } ;
         
my $hash2 = DBM::Deep->new({file => "bar.db"}) ;
$hash2 = {
          'key1' => 'value1' ,
          'key3' => 'value3'
         } ;
         
# use the Data Dumper Dump function to get name of hashes rather than $var1 etc.

say Data::Dumper->Dump( [$hash1,$hash2] , [ qw{hash1 hash2} ] ) ;

say '' ;
         
foreach my $key (keys %{$hash1}) {
	
	# if a key in %hash2 does not exist that is in %hash1
	
	unless (exists $hash2->{$key}) {
		say "$key exists in \$hash1" ;
		say "$key does not exist in \$hash2" ;
	}
}
############
# produces #
############
# $hash1 = {
#           'key2' => 'value2',
#           'key1' => 'value1'
#         };
# $hash2 = {
#           'key3' => 'value3',
#           'key1' => 'value1'
#         };


# key2 exists in $hash1
# key2 does not exist in $hash2


