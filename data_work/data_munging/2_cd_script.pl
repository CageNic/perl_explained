###############################
# perl data munging exercise2 #
###############################

###########################
# hash of array of hashes #
###########################

# push hash reference onto a hash of arrays
# to create hash of array of hashes

# using map to map the hash key/value from the array of hashes section
# of hash of array of hashes

# database.db

#!/usr/bin/perl
use strict ;
use warnings ;
use Data::Dumper ;
use feature qw(say) ;

my %years ;
open (my $fh , "<" , "cd_database.db") ;
while (my $lines = <$fh>)
{
 # skip header row
 next if $. == 1 ;
 chomp $lines ;
 my ($artist,$title,$label,$date) = split (/\t/ , $lines) ;
 
 # no $date in hash ref
 # $date is currently array element - 4th field - not added to hash ref 
 my $rec = {
           'artist' => $artist ,
           'title'  => $title ,
           'label'  => $label
          } ;
 push @{ $years{$date} } , $rec ;

}
 close $fh ;

 foreach my $element (keys %years)
 {
  my $count = scalar @{ $years{$element} } ;

  say "In $element, $count CD's were produced" ;
  say "They are;" ;
  say map { "$_->{title}\t$_->{artist}" }  @{ $years{$element} } ;
}

print Dumper (\%years) ;
exit ;
############
# produces #
############
# In 1992, 1 CD's were produced
# They are;
# Dirt    Alice In Chains
# In 1989, 1 CD's were produced
# They are;
# Bleach  Nirvana
# In 1994, 1 CD's were produced
# They are;
# Superunknown    Soundgarden
# In 1993, 1 CD's were produced
# They are;
# Vs      Pearl Jam

# $VAR1 = {
#          '1993' => [
#                      {
#                        'label' => 'Hut',
#                        'artist' => 'Pearl Jam',
#                        'title' => 'Vs'
#                      }
#                    ],
#          '1989' => [
#                      {
#                        'label' => 'Geffin',
#                        'artist' => 'Nirvana',
#                        'title' => 'Bleach'
#                      }
#                    ],
#          '1992' => [
#                      {
#                        'artist' => 'Alice In Chains',
#                        'title' => 'Dirt',
#                        'label' => 'RCA'
#                      }
#                    ],
#          '1994' => [
#                      {
#                        'title' => 'Superunknown',
#                        'artist' => 'Soundgarden',
#                        'label' => 'Geffen'
#                      }
#                    ]
#        };
