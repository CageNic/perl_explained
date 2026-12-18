###################
# DBM::Deep part7 #
###################

#!/usr/bin/perl
use strict ;
use warnings ;
use DBM::Deep ;

my $db = DBM::Deep->new('file.db') ;
$db->{'key1'}="stuff" ;
delete $db->{'key1'}  ;
if ($db->exists{"key"}) {
	print "Yay\n" ;
	}
$db->clear() ;

# Alternate use with tie

tie my %db,'DBM::Deep', 'foo.db' ;
$db{key} = 'value' ;
print $db{key} ;

tied (%db)->put('key' => 'value') ;
print tied(%db)->get('key') ;

# Multilevel keys

$db->{'key1'}->{'subkey1'} = "more stuff"  ;
$db->{'wine'}->{'red'}->{'taste'} = "good" ;
$db->{'invoice'}->{'16738'}->{'customernum'} = 455 ;

# Get keys or values

@k = keys(%$db)   ;
@k = values(%$db) ;
@k = keys( %{$dbm->{'A'}} ) ; # Gets subkeys for 'A'


