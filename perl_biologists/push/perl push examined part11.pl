#############################
# perl push examined part11 #
#############################

#!/usr/bin/perl
use strict ;
use warnings ;
use feature 'say' ;
use Data::Dumper ;

my %hash = (
	    'outer1' => {
			 'inner1' => 'key1' ,
	                 'inner2' => 'key2'
		        } ,
	    'outer2' => {
			  'inner3' => 'key3' ,
			  'inner4' => 'key4'
                         } 
           ) ;

#############################################
# getting to the outer keys - outer1 outer2 #
#############################################
while (my($key1,$ref1) = each %hash) {
	say $key1 ;
	}
############
# produces #
############
# outer2
# outer1

######################
# things to consider #
######################
# if this were a standard hash
# it would be - while (my($key,$val) = each %hash)
# $key would be the key
# value would be the value

# so...while (my($key1,$ref1) = each %hash) {

# $ref1 is a reference to outer1 outer2
# that reference being the entire hash key value (not just the key, not just the value) of...
# inner1 => key1
# inner2 => key2
# inner3 => key3
# inner4 => key4

############
# prove it #
############

# dereference the $ref1 to %{$ref1} and print it

while (my($key1,$ref1) = each %hash) {
        say $key1   ;
	say %{$ref1} ;
        }
#####################################
# produces                          #
#####################################
# outer2                    # $key2 #
# inner4key4inner3key3      # $ref1 #
# outer1                    # $key1 # 
# inner1key1inner2key2      # $ref1 #
##################################### 

##########################
# hot to treat the $ref1 #
##########################

# could we use a foreach loop on it?

#######
# yes #
#######

while (my($key1,$ref1) = each %hash) {
	foreach my $inner (keys %{$ref1}) {
	say "$inner: $ref1->{$inner}" ;
        }
}
############
# produces #
############
# inner4: key4
# inner3: key3
# inner1: key1
# inner2: key2

# what about another while loop?

#######
# yes #
#######

while( my( $key1, $ref1 ) = each %hash ) {
  while( my( $innerkey, $value ) = each %{$ref1} ) {
	say "$innerkey: $value" ;
	}
}
############
# produces #
############
# inner4: key4
# inner3: key3
# inner1: key1
# inner2: key2

#####################################
# push the key values onto an array #
#####################################

# either in the foreach...

my @array ;
while (my($key1,$ref1) = each %hash) {
        foreach my $inner (keys %{$ref1}) {
        say "$inner: $ref1->{$inner}" ;
	push ( @array , { $inner => $ref1->{$inner} } ) ;
        }
}
say Dumper (\@array) ;
############
# produces #
############
# $VAR1 = [
#          {
#            'inner4' => 'key4'
#          },
#          {
#            'inner3' => 'key3'
#          },
#          {
#            'inner1' => 'key1'
#          },
#          {
#            'inner2' => 'key2'
#          }
#        ];
######
# or #
######
my @new_array ;
while( my( $key1, $ref1 ) = each %hash ) {
  while( my( $innerkey, $value ) = each %{$ref1} ) {
        say "$innerkey: $value" ;
	push ( @new_array , { $innerkey => $value } ) ;
        }
}
say Dumper (\@new_array) ;
############
# produces #
############
# as per previous array

# or...push the hash ref rather than key values to array

my $new_hash_ref ;
my @new_new_array ;

while( my( $key1, $ref1 ) = each %hash ) {
  while( my( $innerkey, $value ) = each %{$ref1} ) {
	$new_hash_ref->{$innerkey} = $value ;
 	push ( @new_new_array , $new_hash_ref ) ;
	}
}
say Dumper (\@new_new_array) ;
#############################
# produces                  #
# better   result           #
# but what's the $var1->[0] #
#############################
# $VAR1 = [
#          {
#            'inner4' => 'key4',
#            'inner1' => 'key1',
#            'inner2' => 'key2',
#            'inner3' => 'key3'
#          },
#          $VAR1->[0],
#          $VAR1->[0],
#          $VAR1->[0]
#        ];

#######################
# or...better results #
# @array = $hash_ref  #
#######################

my @new_new_new_array ;
while( my( $key1, $ref1 ) = each %hash ) {
  while( my( $innerkey, $value ) = each %{$ref1} ) {
	@new_new_new_array = ($new_hash_ref) ;
	}
}
say Dumper (\@new_new_new_array) ;
############
# produces #
############
# $VAR1 = [
#          {
#            'inner4' => 'key4',
#            'inner1' => 'key1',
#            'inner2' => 'key2',
#            'inner3' => 'key3'
#          }
#        ];

