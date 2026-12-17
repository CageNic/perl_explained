#################################
# perl data munging exercise2_b #
#################################

###########################
# hash of array of hashes #
###########################

#################################################################
# instead of using push...                                      #
# push @{ $years{$date} } , $rec ;                              #
#                                                               #
# just assign $rec (the hash reference) to the hash of arrays   #
# @{$years{$date}} = $rec ;                                     #
#################################################################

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
 #==================================#
 # push @{ $years{$date} } , $rec ; #
 #==================================#
 
 @{$years{$date}} = $rec ;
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
