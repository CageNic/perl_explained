#####################
# DBM::Deep part 10 #
#####################

#!/usr/bin/perl
use strict ;
use warnings ;
use DBM::Deep ;
use Data::Dumper ;
use feature 'say' ;

###############################################################
# using the import function to tie an existing hash to a file #
###############################################################

my $established_hash_ref = {
	                        1 =>
	                             {
	                              key1 => 'value1' ,
	                              key2 => 'value2' ,
	                              key3 => 'value3'
							  } ,
							2 => 
							     {
								  key4 => 'value4' ,
								  key5 => 'value5' ,
								  key6 => 'value6'
								 }
							 } ;
	                             

# type optional for hash or hash ref
# type compulsory for array or array ref

my $imported_hash_ref = DBM::Deep->new({file => "baz.db", type => DBM::Deep->TYPE_HASH}) ;

$imported_hash_ref->import($established_hash_ref) ;

# don't need the in memory $established_hash_ref

$established_hash_ref = () ;

# test it is empty
# use the Data Dumper Dump function to get name of hashes rather than $var1 etc.

say Data::Dumper->Dump( [$established_hash_ref] , [ qw{established_hash_ref} ] ) ;

# the $established has_ref in memory is undefined
# and exists on disk as $imported_hash_ref
 
say Data::Dumper->Dump( [$imported_hash_ref] , [ qw{imported_hash_ref} ] ) ;

#########################################
# create an array ref of hash of hashes #
#########################################

my $array_ref ;
push(@{$array_ref},$imported_hash_ref) ;
say Data::Dumper->Dump( [$array_ref] , [ qw[array_ref] ] ) ;

############
# produces #
############
# $established_hash_ref = undef;

# $imported_hash_ref = bless( {
#                              '1' => bless( {
#                                              'key1' => 'value1',
#                                              'key2' => 'value2',
#                                              'key3' => 'value3'
#                                            }, 'DBM::Deep::Hash' ),
#                              '2' => bless( {
#                                              'key6' => 'value6',
#                                              'key5' => 'value5',
#                                              'key4' => 'value4'
#                                            }, 'DBM::Deep::Hash' )
#                            }, 'DBM::Deep::Hash' );
#
# $array_ref = [
#               bless( {
#                        '1' => bless( {
#                                        'key1' => 'value1',
#                                        'key2' => 'value2',
#                                        'key3' => 'value3'
#                                      }, 'DBM::Deep::Hash' ),
#                        '2' => bless( {
#                                        'key6' => 'value6',
#                                        'key5' => 'value5',
#                                        'key4' => 'value4'
#                                      }, 'DBM::Deep::Hash' )
#                      }, 'DBM::Deep::Hash' )
#             ];
