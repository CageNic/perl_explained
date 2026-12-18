####################################################################################
# perl complex data structures cheat sheet examined - hash of arrays part14        #
####################################################################################

#################
# hash of array #
#################

#########################################
# some tricks with join, map and slices #
#########################################

my %hoa = (
           'key1' => [qw(foo bar baz)] ,
           'key2' => [qw(baz bar foo)] ,
           'key3' => [qw(foofoo bazbaz barbar)] ,
           'key4' => [qw(bar baz foo)]
           ) ;

# to get the hash keys...as per any hash - getting the outermost hash keyy#
# first loop gets to them (or just the one key perhaps if an API return)

foreach my $key (keys %hoa) {
 print $key , "\n" ;
 }
############
# produces #
############
# key1
# key2
# key3
# key4

#####################################################
# to get to all the array elements...of just 'key1' #
#####################################################

print join ( " " , @{$hoa{'key1'}} ) , "\n" ;

################################################################################################################
# or if it were a hoa reference (see perl complex data structures cheat sheet examined - hash of arrays part7) #
#                                                                                                              #
# print join (" " , @{$hoa->{'key1'}} , "\n" ;                                                                 #
################################################################################################################

# to get to a specific key1 array element

print join ( " " , $hoa{'key1'}->[0] ) , "\n" ;

############
# produces #
############
# foo bar baz
# foo

#####################################################################
# a slice for a selection of certain hash keys in the hash of array #
# using map                                                         #
#####################################################################

my @slice = ('key1','key3') ;
print join ( " " , map { @$_ } @hoa{@slice} ) , "\n" ;

############
# produces #
############
# foo bar baz foofoo bazbaz barbar

######################################################################
# which is a shortcut of (not using a slice) - produces same results #
######################################################################

print join ( " " , map { @$_ }  @hoa{'key1','key3'} ) , "\n" ;

############
# produces #
############
# foo bar baz foofoo bazbaz barbar


