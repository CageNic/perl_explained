##################################################################################################
# perl map function examined - creating arrays and hashes - transforming data structures - part4 #
##################################################################################################


########################################################
# transformm - map to create hash from array of hashes #
########################################################

##################################################################################
# note - only works if the keys are unique                                       #
# they don't need to be in an array of hashes                                    #
# but they do need to be in the array of hashes if transforming to standard hash #
##################################################################################

#!/usr/bin/perl
use strict;
use warnings;
use Data::Dumper;

my @aoh = (
           {
            id      => 1,
            name    => 'Bob',
           },
           {
            id      => 2,
            name    => 'Anne',
           },
           {
            id      => 3,
            name    => 'Frank'
           }
         );

my %hash = map { $_->{id} => $_->{name} } @aoh;

print map { "$_ \t $hash{$_}\n" } keys %hash;

############
# produces #
############
# 2 	 Anne
# 3 	 Frank
# 1 	 Bob

##################################################################
# transformm - map to create hash of hashes from array of hashes #
##################################################################

##################################################################################               
# note - only works if the keys are unique                                       #
# they don't need to be in an array of hashes                                    #
# but they do need to be in the array of hashes if transforming to standard hash #
##################################################################################

##########################################################
# use { $_->{id} => assigns the id as the outer hash key #
##########################################################

#       => { commences the inner hash
#       name => is declaring 'name' as the inner hash key
#       => $_->{name} is the inner hash value             

%hash = map { $_->{id} => { name => $_->{name} } } @aoh;

print Dumper (\%hash);

############
# produces #
############
# $VAR1 = {
#          '1' => {
#                   'name' => 'Bob'
#                 },
#          '2' => {
#                   'name' => 'Anne'
#                 },
#          '3' => {
#                   'name' => 'Frank'
#                 }
#        };

#################################################################
# transform - map to create array of hashes from hash of hashes #
#################################################################

my %hoaoh = (
             key1 => {
				      id  => 1,
				      name => 'Bob',
				      },      
             key2 => {
				      id => 2,
				      name => 'Anne',
				     },
		     key3 => {
				      id => 3,
				      name => 'Frank',
				     }
	        );
	        
my @AoH = map { $hoaoh{$_} } keys ( %hoaoh );

print Dumper (\@AoH);

############
# produces #
############
# $VAR1 = [
#          {
#            'id' => 1,
#            'name' => 'Bob'
#          },
#          {
#            'id' => 3,
#            'name' => 'Frank'
#          },
#          {
#            'name' => 'Anne',
#            'id' => 2
#          }
#        ];
