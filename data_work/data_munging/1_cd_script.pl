###############################
# perl data munging exercise1 #
###############################

# cat cd_database.db

# Artist  Title   Label   Released
# Soundgarden     Superunknown    Geffen  1994
# Alice In Chains Dirt    RCA     1992
# Pearl Jam       Vs      Hut     1993
# Nirvana Bleach  Geffin  1989

#!/usr/bin/perl
use strict ;
use warnings ;
use feature qw(say) ;

my %years ;
open (my $fh , "<" , "cd_database.db") ;
while (my $lines = <$fh>)
{
 # skip header row
 next if $. == 1 ;
 chomp $lines ;
 my @array = split (/\t/ , $lines) ;
 
 my $year = $array[3] ;
 $years{$year}++ ;

 # or...my $year = split (/\t/ , $lines) [3] ;
}
close $fh ;

 foreach my $counter (keys %years)
 {
  say "in $counter, $years{$counter} CD's were produced" ;
 }
exit ;
############
# produces #
############
# in 1994, 1 CD's were produced
# in 1992, 1 CD's were produced
# in 1989, 1 CD's were produced
# in 1993, 1 CD's were produced