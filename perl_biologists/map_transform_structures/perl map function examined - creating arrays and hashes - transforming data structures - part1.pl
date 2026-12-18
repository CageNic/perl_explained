##################################################################################################
# perl map function examined - creating arrays and hashes - transforming data structures - part1 #
##################################################################################################

# the map function is used for transforming lists element-wise: given a list and a code block
# map builds a new list (or hash) with elements derived from the corresponding elements of the original

####################################################
# transform array on left based on arrray on right #
####################################################

#!/usr/bin/perl
use strict;
use warnings;
use Data::Dumper;

my @arr = qw(Hello hi ola Ola zebra Zulu ant bee);

my @upper   = map {uc}     @arr;    # works
my @upper_1 = map {uc $_ } @arr;    # works - preferred method - demonstrates $_ being used

print join (' ' , @upper)   , "\n";
print join (' ' , @upper_1) , "\n";

############
# produces #
############
# HELLO HI OLA OLA ZEBRA ZULU ANT BEE
# HELLO HI OLA OLA ZEBRA ZULU ANT BEE


# my @upper_2 = map {uc @arr};      # doesn't work - syntax error

my @upper_3 = uc @arr;              # returns the number of elements in list
                                    # if need the number of elements use 'scalar' to a var
print join (' ' , @upper_3) , "\n";

############
# produces #
############
# 8

my @sum = (1,2,3,4);
my @double  = map {$_ * 2} @sum;

print join (' ' , @double) , "\n";
############
# produces #
############
# 2 4 6 8

##########################################
# substitute elements of array using map #
##########################################

my @array = qw(moon noon soon goon) ;

@array = map { $_ =~ s/oon/un/g; $_ } @array;

print join (',' , @array) , "\n" ;

############
# produces #
############
# mun,nun,sun,gun

#################################################################
# taking a hash - using an array slice to use on the right side #
# to delete hash keys and create a new hash                     #
#################################################################

my %films = (
             'horror'  => 'Dracula',
             'romance' => 'Romeo and Juliet',
             'drama'   => 'Gone With The Wind',
             'comedy'  => 'Trading Places',
             'sci-fi'  => 'Star Wars'  
          );
          
######################################################
# using the delete function directly on a hash slice #
######################################################

# delete @films{('horror','comedy')} ; # or assign 'horror' 'comedy' to an array slice
                                       # my @deletion = ('horror','comedy');
                                       # and use as;     delete @films{@deletion}

################################################################################################                                       
# using map to create a new hash from original hash - not deleting anything from original hash #
################################################################################################

############################################################################################
# when creating a hash with map, we use the fat comma => (or just a comma - but confusing) #
############################################################################################

#################################################
# when printing a hash with map - don't need => #
#################################################

###########################################################################################################################
# use these array elements as keys to a new hash                                                                          #
# we use the %films hash in the map block as the values from the keys (which are contained in the array being mapped from #
###########################################################################################################################

my @deletion = qw(horror comedy);
my %newhash = map { $_ => $films{$_} } @deletion;

############################
# print %newhash using map #
############################

#############################################################
# note the => isn't doing anything other than being printed #
#############################################################

# this just prints the %newhash key - $_
# and the %newhash value            - $newhash{$_}
# from the keys of %newhash         - emulating a foreach loop

print map { "$_ => $newhash{$_}\n" } keys %newhash;

############
# produces #
############
# horror => Dracula
# comedy => Trading Places

###################################################
# so we could use anthing - comma, tab space etc. #
###################################################

print map { "$_ \t $newhash{$_}\n" } keys %newhash;

############
# produces #
############
# horror 	 Dracula
# comedy 	 Trading Places

################################################################################################
# transformm - map to create hash from array - don't need an existing hash to create a new one #
################################################################################################

#####################################
# create a hash... so we use =>     #
# use $_ twice from @names          #
# first  $_ becomes the key         #
# second => length $_ becomes value # 
#####################################


my @names = qw(bob anne frank jill);

my %lengths = map { $_ => length $_ } @names;

while (my ($key, $value) = each %lengths) {
  print "$key has $value characters\n";
}

############
# produces #
############ 
# frank has 5 characters
# anne has 4 characters
# jill has 4 characters
# bob has 3 characters

###############################################################################################
# transform - map to create hash from array - don't need an existing hash to create a new one #
###############################################################################################

#######################################
# hash key is $_        from @numbers #
# hash value is $_ * 2  from @numbers #
#######################################

my @numbers = (1,2,3,4);

my %numbers = map {$_ => $_ * 2} @numbers;

foreach my $key (keys %numbers) {
  print "$key \t $numbers{$key}\n";
}
############
# produces #
############
# 4 	 8
# 3 	 6
# 2 	 4
# 1 	 2

########################################################
# transformm - map to create hash from array of hashes #
########################################################

##################################################################################
# note - only works if the keys are unique                                       #
# they don't need to be in an array of hashes                                    #
# but they do need to be in the array of hashes if transforming to standard hash #
##################################################################################

my @aoh = (
           {
            id      => 1,
            name    => 'Bob',
           },
           {
            id      => 2,
            name    => 'Anne',
           },
           {
            id      => 3,
            name    => 'Frank'
           }
         );


my %hash = map { $_->{id} => $_->{name} } @aoh;

print map { "$_ \t $hash{$_}\n" } keys %hash;

############
# produces #
############
# 1 	 Bob
# 3 	 Frank
# 2 	 Anne

##################################################################
# transformm - map to create hash of hashes from array of hashes #
##################################################################

my @aoh = (
           {
            id      => 1,
            name    => 'Bob',
           },
           {
            id      => 2,
            name    => 'Anne',
           },
           {
            id      => 3,
            name    => 'Frank'
           }
         );

# note - only works on unique keys (which they don't need to be in array of hashes)

# use { $_->{id} => assigns the id as the outer hash key

# => { commences the inner hash
# name => is declaring 'name' as the inner hash key
# => $_->{name} is the inner hash value

%hash = map { $_->{id} => { name => $_->{name} } } @aoh;

print Dumper (\%hash);

############
# produces #
############
# $VAR1 = {
#          '1' => {
#                   'name' => 'Bob'
#                 },
#          '2' => {
#                   'name' => 'Anne'
#                 },
#          '3' => {
#                   'name' => 'Frank'
#                 }
#        };

###################
# no need for map #
###################

################################################################################################
# if you have an array with an even number of elements, you can directly assign an array to it #
# and each element becomes a key/value                                                         #
# an odd number of elements...the end element (key with no value is not included in the hash   #
################################################################################################

########
# even #
########

my @stuff = qw(key1 value1 key2 value2 key3 value3 key4 value4);
my %stuff = @stuff;
print Dumper (\%stuff);

############
# produces #
############
# $VAR1 = {
#          'key3' => 'value3',
#          'key4' => 'value4',
#          'key1' => 'value1',
#          'key2' => 'value2'
#        };
        
#######
# odd #
#######

my @stuffs = qw(key1 value1 key2 value2 key3 value3 key4 value4 key5);
my %stuffs = @stuff;
print Dumper (\%stuffs);

############
# produces #
############
# $VAR1 = {
#          'key3' => 'value3',
#          'key4' => 'value4',
#          'key1' => 'value1',
#          'key2' => 'value2'
#        };

#####################################################################
# specifying the keys values from a hash to array - not needing map #
#####################################################################

my %worksheet_1 = (
                   1 => 'Andy Murray',
                   2 => 'Novak',
                   3 => 'Roger'
                  );
                  
my %worksheet_2 = (
                    1 => 'Andy Murray',
                    2 => 'Novak',
                    3 => 'Roger',
                    4 => 'Serena',
                    5 => 'Ana',
                    6 => 'Martina'
                  );
                                   
my @small_list = values %worksheet_1 ;
my @big_list   = values %worksheet_2 ;

###############################################
# using map to create a hash from array       #
# giving an arbitraty value to the hash value #
###############################################

#############################################################
# the keys for %all_players are the values from %worksheet1 #
#############################################################

my %all_players = map { $_ => 1 } @small_list;

#########################################################################################
# creating a new array by grepping any values of %all_players that are not in @big_list #
#########################################################################################

###################################################################################
# not grep - use ! on hash value (!$all_players = reverse grep), do not use !grep #
###################################################################################

my @uncommon = grep { !$all_players{$_} } @big_list; 

#########################################################################################
# create another new array by grepping the values of %all_players that are in @big_list #
#########################################################################################

my @common = grep { $all_players{$_} } @big_list;

print join ("\n" , @common)   , "\n";
print join ("\n" , @uncommon) , "\n";
############
# produces #
############
# Andy Murray
# Novak
# Roger

# Ana
# Martina
# Serena

########################################################
# map is not restricted to having one output per input #
########################################################

###############################################################################
# can assign the elements of hello to the new array as many times as required #
###############################################################################

my @hello = qw(foo bar baz);

my @new_hello = map {$_ , $_ , $_ , $_} @hello;

# or

@new_hello = map {$_ => $_ => $_ => $_} @hello;

print join (' ' , @new_hello) , "\n";
############
# produces #
############
# foo foo foo foo bar bar bar bar baz baz baz baz

@new_hello = map {"$_ " x 4} @hello;
print join (' ' , @new_hello) , "\n";
############
# produces #
############
# foo foo foo foo  bar bar bar bar  baz baz baz baz 


#####################################################################
# wrong - the repetition operator acts on the preceeeding character #
# which is a space - so it repeats the space 4 times - not $_       #
#####################################################################

@new_hello = map {$_ , " " x 4} @hello;
# foo      bar      baz

######################################################
# wrong - needs a comma or fat comma - doesn't print #
######################################################

# @new_hello = map {$_ $_ $_ $_} @hello;












