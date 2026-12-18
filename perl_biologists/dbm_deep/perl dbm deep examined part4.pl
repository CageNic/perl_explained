###################
# DBM::Deep part4 #
###################

# tie hash reference
# 
#!/usr/bin/perl
use strict ;
use warnings ;
use DBM::Deep ;
use feature 'say' ;
  
my $hash_ref = DBM::Deep->new("foo.db");

##################################
# create a simple hash key value #
##################################

$hash_ref->{key1} = 'value1' ;

#################################################
# what about put...                             #
# even though hash ref - not using curly braces #
# it works                                      #
#################################################

$hash_ref->put(key2 => 'value2') ;

##########################################
# try using put and the hash ref with {} #
# it works                               #
##########################################

$hash_ref->put(key3 => 'value3') ;

#####################
# retrieve the data #
#####################

say $hash_ref->{key1} ;
say $hash_ref->{key2} ;
say $hash_ref->{key3} ;

exit ;
############
# produces #
############
value1
value2
value3

