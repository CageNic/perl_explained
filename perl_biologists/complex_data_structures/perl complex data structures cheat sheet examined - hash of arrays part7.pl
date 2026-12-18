############################################################################
# perl complex data structures cheat sheet examined - hash of arrays part7 #
############################################################################

#!/usr/bin/perl
use strict ;
use warnings ;
use feature 'say' ;

#######
# hoa #
#######
my %hoa = (
			'key1' => [qw(foo bar baz)] ,
			'key2' => ['foobar','foobaz'] 
		  ) ;
		  
say join ( " " , @{$hoa{key1}} ) ;              # syntax 

say "" ;

#################
# hoa reference #
#################

my $hoa_ref = {
			'key1' => ['foo','bar','baz'] ,
			'key2' => ['foobar','foobaz'] 
		  } ;

say join ( " " , @{$hoa_ref->{key1}} ) ;        # syntax

exit ;
############
# produces #
############
# foo bar baz
# foo bar baz
