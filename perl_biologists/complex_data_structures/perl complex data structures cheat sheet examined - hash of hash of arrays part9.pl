####################################################################################
# perl complex data structures cheat sheet examined - hash of hash of arrays part9 #
####################################################################################

#!/usr/bin/perl
use strict ;
use warnings ;
use feature 'say' ;

#########
# hohoa #
#########

my %hohoa = ( 'outerkey1' =>  {
			                 'key1' => [qw(foo bar baz)] ,
			                 'key2' => ['foobar','foobaz'] 
			                  }
		    ) ;
		  
say join ( " " , %{$hohoa{outerkey1}} ) ;              # syntax 

############
# produces #
############
# key2 ARRAY(0x963e178) key1 ARRAY(0x96248ec)          # the inner hash values are array references

foreach my $key (keys %hohoa) {                        # syntax
	say $key ;
 }
 
############
# produces #
############
# outerkey1

foreach my $key (keys %hohoa) {                        # syntax
	foreach my $innerkey ( keys %{$hohoa{$key}} ) {
		say $innerkey ;
	}
 }
############
# produces #
############
# key1
# key2

foreach my $key (keys %hohoa) {                        # syntax
	foreach my $innerkey ( keys %{$hohoa{$key}} ) {
		foreach my $arraydata ( @{$hohoa{$key}{$innerkey}} ) {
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

###############################################
# directly using - @{$hohoa{$key}{$innerkey}} #
###############################################

foreach my $key (keys %hohoa) {                        # syntax
	foreach my $innerkey ( keys %{$hohoa{$key}} ) {
			say "$key $innerkey @{$hohoa{$key}{$innerkey}}" ;
		}
	}
############
# produces #
############
# outerkey1 key2 foobar foobaz
# outerkey1 key1 foo bar baz
