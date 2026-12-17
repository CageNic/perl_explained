
################################
# perl data munging exercise5  #
################################

# array of hashes...not hash of array of hashes 

# database.db

#!/usr/bin/perl
use strict ;
use warnings ;
use Data::Dumper ;
use feature qw(say) ;

my @CDs ;
sub input {
           my @attrs = qw(artist title label year) ;
           open (my $fh,"<","database.db") ;
           while (my $lines = <$fh>) {    # STDIN from command line to which CD attribute
           chomp $lines ;
           my %rec ;
           @rec{@attrs}=split(/\t/,$lines) ;
           push (@CDs,\%rec) ;
                            }
           close $fh ;
           }
input() ;
say Dumper (\@CDs) ;
exit ;
############
# produces #
############
# $VAR1 = [
#          {
#            'year' => '1992',
#            'label' => 'HUT',
#            'title' => '10',
#            'artist' => 'pearl jam'
#          },
#          {
#            'artist' => 'nirvana',
#            'title' => 'nevermind',
#            'label' => 'Geffin',
#            'year' => '1992'
#          }
#        ];         