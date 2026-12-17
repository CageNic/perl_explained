################################
# perl data munging exercise 6 #
################################

#############################
# forming a hash with style #
#############################

# using a hash slice
# how do we know its a hash slice?
# check the syntax; @hash{@array} = split(/\t/,$_) ;
# we've already declared @array prior to the split
# so effectively, @hash{@array} = split(/\t/,$_) ;
# is replacing this method...

#  my ($artist,$title,$label,$date) = split (/\t/ , $lines) ;
# or...
# my %hash ;
# ($hash{$artist}, $hash{$title}, $hash{$label}, $hash{$date}) = split (/\t/ , $lines) ;

# or this method...

# $hash{'artist'} = $array[0] ;
# $hash{'title'}  = $array[1] ;
# $hash{'label'}  = $array[2] ;
# $hash{'date'}   = $array[3] ;

#!/usr/bin/perl
use strict ;
use warnings ;
use Data::Dumper ;
use feature qw(say) ;
my %hash ;
while (<DATA>) {
chomp ;
my @array = qw/artist title label year/ ;
# hash slice
@hash{@array} = split(/\t/,$_) ;
foreach my $line (keys %hash) {
 say "$line\t$hash{$line}" ;
}
}


 
 __DATA__
Soundgarden	Superunknown	Geffen	1994
Alice In Chains	Dirt	RCA	1992
Pearl Jam	Vs	Hut	1993
Nirvana	Bleach	Geffin	1989