###################
# DBM::Deep part5 #
###################

# tie array reference
# 
#!/usr/bin/perl
use strict ;
use warnings ;
use DBM::Deep ;
use feature 'say' ;
  
my $array_ref = DBM::Deep->new(
                               file => "foobar.db" ,
                               type => DBM::Deep->TYPE_ARRAY
                               ) ;

#################################
# create an undeclared hash ref #
#################################
# push it to the tied array ref
# no need to dereference the array reference as would normally need to

$array_ref->push(
                 {
	              key1 => 'value1' ,
	              key2 => 'value2' ,
	              key3 => 'value3' 
	             }
	            ) ;
foreach my $element (@$array_ref) {
	say $element->{key1} ;
}
exit ;
############
# produces #
############
# value1

