#####################################################################################
# perl complex data structures cheat sheet examined - hash of hash of arrays part10 #
#####################################################################################

#####################################
# as per part9 but using references #
#####################################

#!/usr/bin/perl
use strict ;
use warnings ;
use feature 'say' ;

#############
# hohoa_ref_ref #
#############

my $hohoa_ref = { 'outerkey1' =>  {
			                 'key1' => [qw(foo bar baz)] ,
			                 'key2' => ['foobar','foobaz'] 
			                  }
		    } ;
		  
say join ( " " , %{$hohoa_ref->{outerkey1}} ) ;                 # syntax 

############
# produces #
############
# key2 ARRAY(0x8556190) key1 ARRAY(0x853c8ec)                   # the inner hash values are array references


foreach my $key ( keys %{$hohoa_ref} ) {                        # syntax
	say $key ;
 }
 
############
# produces #
############
# outerkey1

foreach my $key ( keys %{$hohoa_ref} ) {                        # syntax
	foreach my $innerkey ( keys %{$hohoa_ref->{$key}} ) {
		say $innerkey ;
	}
 }
############
# produces #
############
# key1
# key2

foreach my $key ( keys %{$hohoa_ref} ) {                        # syntax
	foreach my $innerkey ( keys %{$hohoa_ref->{$key}} ) {
		foreach my $arraydata ( @{$hohoa_ref->{$key}->{$innerkey}} ) {
			say $arraydata ; 
		}
	}
 }
############
# produces #
############
#foo
# bar
# baz
# foobar
# foobaz

###############################################################################
# not using $arraydata to get the inner hash values - i.e. the array elements #
###############################################################################

##############################
# i.e. no third foreach loop #
##############################

###################################################
# directly using - @{$hohoa_ref{$key}{$innerkey}} #
###################################################

foreach my $key ( keys %{$hohoa_ref} ) {                        # syntax
	foreach my $innerkey ( keys %{$hohoa_ref->{$key}} ) {
			say "$key $innerkey @{$hohoa_ref->{$key}->{$innerkey}}" ;
		}
	}
############
# produces #
############
# outerkey1 key2 foobar foobaz
# outerkey1 key1 foo bar baz
