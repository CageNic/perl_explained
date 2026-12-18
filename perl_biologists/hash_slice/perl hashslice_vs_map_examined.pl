###################################
# perl hash slice vs map examined #
###################################

#!/usr/bin/perl
use strict ;
use warnings ;

my %films = (
             'horror'  => 'Dracula',
             'romance' => 'Romeo and Juliet',
             'drama'   => 'Gone With The Wind',
             'comedy'  => 'Trading Places',
             'sci-fi'  => 'Star Wars'  
          ) ;
############################
# delete with a hash slice #
############################

# delete @films{('horror','comedy')} ;

# foreach my $key (keys %films) {
# print "$films{$key}" , "\n" ;
# }

############
# produces #
############
# Romeo and Juliet
# Gone With The Wind
# Star Wars
#######################
# using map to delete #
#######################

# create an array whose elements are the keys of the hash... where you want these keys/values deleted

my @delete = qw(horror comedy) ;

# use these array elements as keys to a new hash

my %newhash = map { $_ => $films{$_} } @delete ;

# %newhash contains key/values as specified by @delete

foreach my $key (keys %newhash) {
print "$newhash{$key}" , "\n" ;
}
print "\n" ;

# mix the 2 hashes in a foreach loop with delete
# loop through the original (bigger) hash keys
# but delete the keys and values taken from the new hash

foreach my $key (keys %films) {  
delete $newhash{$key} ;
}
$newhash{'silent'}='The General' ;












# check what remains in both hashes

print map { "$_ => $newhash{$_}\n\n" } keys %newhash ;
print map { "$_ => $films{$_}\n" } keys %films  ;

if (%newhash) {     # if true %newhash
 print "\%newhash exists" , "\n" ;
}
else {
      print "\%newhash does not exist" , "\n" ;
     }

# empty %newhash entirely

%newhash = () ;

if (%newhash) {     # if true %newhash
 print "\%newhash exists" , "\n" ;
}
else {
      print "\%newhash does not exist" , "\n" ;
     }
exit ;
