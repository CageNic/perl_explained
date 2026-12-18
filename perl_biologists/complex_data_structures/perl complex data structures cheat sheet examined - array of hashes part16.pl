##############################################################################
# perl complex data structures cheat sheet examined - array of hashes part16 #
##############################################################################

##################################################################
# perl printing to file using dumper, join and / or map examined #
##################################################################

############################################################
# hash of array of hashes with hash of arrays incorporated #
############################################################

# file handle comes first
# funcion comes second

# when using join and map - join comes first

#!/usr/bin/perl
use strict ;
use warnings ;
use Data::Dumper ;



my $hoaoh = {
             'first' => [
                         {
                          a => 1,
                          b => ['hello','there'],
                          c => 4
                         },
                         {
                          a => 5,
                          b => ['hi','there'],
                          c => 8
                          },
                         ],
             'second' => [
                          {
                           a => 9,
                           b => ['howdy','partner'],
                           c => 12
                          },
                         {
                          a => 13,
                          b => ['good','day'],
                          c => 14
                          }
                         ]
             } ;

################
# using Dumper #
################

open (my $fh,'>',"out.txt") ;
print $fh Dumper ($hoaoh) ;
close $fh ;

##############
# using join #
##############

# joining the hash values, and the array elements
# the array elements (not just the hash keys), are joined with whatever is being used with join

open (my $out,'>',"out2.txt") ;
foreach my $key (keys %{$hoaoh}) {
 foreach my $array_key ( @{$hoaoh->{$key}} ) {
  say $out join ( "|" , $array_key->{a},$array_key->{c},@{$array_key->{b}} ) ;
 }
}

############
# produces #
############
# 9|12|howdy|partner
# 13|14|good|day
# 1|4|hello|there
# 5|8|hi|there

# if we don't want the array elements to be separated with what join is using
# we can place it outside the join function
# and use a separate join funcion on the array
# note the use of "|" outside the join function so that it delimits "c" and "b"

open (my $out2,'>',"out3.txt") ;
foreach my $key (keys %{$hoaoh}) {
 foreach my $array_key ( @{$hoaoh->{$key}} ) {
  say $out2 join ( "|" , $array_key->{a},$array_key->{c} ) , "|" , join ( " " ,  @{$array_key->{b}} ) ;
 }
}

############
# produces #
############
# 9|12|howdy partner
# 13|14|good day
# 1|4|hello there
# 5|8|hi there

##############################################################
# alternatively, you can enclose @{$array_ref->{b}} with " " #
#  and it formats @{$array_ref->{b}} with a space separator  #
##############################################################

open (my $out5,'>',"out6.txt") ;
foreach my $key (keys %{$hoaoh}) {
 foreach my $array_key ( @{$hoaoh->{$key}} ) {
  say $out5 join ( "|" , $array_key->{a},$array_key->{c} ) , "|" , "@{$array_key->{b}}" ;
 }
}

############
# produces #
############
# 9|12|howdy partner
# 13|14|good day
# 1|4|hello there
# 5|8|hi there

###############################################################
# note that not using join at all                             #
# but rather \t within the quote marks                        #
# formats the @{$array_key->{b}} array with a space separator #
###############################################################

open (my $out3,'>',"out4.txt") ;
foreach my $key (keys %{$hoaoh}) {
 foreach my $array_key ( @{$hoaoh->{$key}} ) {
  say $out3 "$array_key->{a}\t$array_key->{c}\t@{$array_key->{b}}" ;
 }
}

############
# produces #
############
# 9	12	howdy partner
# 13	14	good day
# 1	4	hello there
# 5	8	hi there


#############
# using map #
#############

open (my $out4,'>',"out5.txt") ;
foreach my $key (keys %{$hoaoh}) {
 print $out4 map { "$_->{a} @{$_->{b}}\n" } @{$hoaoh->{$key}} ;
}

############
# produces #
############
# 9 howdy partner
# 13 good day
# 1 hello there
# 5 hi there

######################
# using join and map #
######################

# note not using @{$array_key->{c}}
# as not same as hash key value slice

# using a slice not assigned to an array

open (my $out6,'>',"out7.txt") ;
foreach my $key (keys %{$hoaoh}) {
 foreach my $array_key ( @{$hoaoh->{$key}} ) {
  say $out6 join ( "," , map { $array_key->{$_} } ('a','c') ) ;
 }
}

############
# produces #
############
# 9,12
# 13,14
# 1,4
# 5,8              
