############################################################################
# perl complex data structures cheat sheet examined - hash of arrays part8 #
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

foreach my $key (keys %hoa) {                   # syntax
	say "$key @{$hoa{$key}}" ;
}
say "" ;

#################
# hoa reference #
#################

my $hoa_ref = {
			'key1' => ['foo','bar','baz'] ,
			'key2' => ['foobar','foobaz'] 
		  } ;

say join ( " " , @{$hoa_ref->{key1}} ) ;        # syntax

say "" ;

foreach my $key ( keys %{$hoa_ref} ) {          # syntax
	say "$key @{$hoa_ref->{$key}}" ;
}
exit ;
############
# produces #
############
# foo bar baz

# key1 foo bar baz
# key2 foobar foobaz

# foo bar baz

# key2 foobar foobaz
# key1 foo bar baz



