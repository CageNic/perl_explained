###################################################
# perl substitution on multiple patterns examined #
###################################################

# substitute what's been found in $1 and $2 with $rep1 and $rep2

#!/usr/bin/perl
use strict;
use warnings;
use feature 'say';

my ($patt1,$patt2,$file) = @ARGV;
die "Need 3 args" unless @ARGV;

my $rep1 =  uc ($patt1);

open (my $fh,'<',$file) or die "Cannot open file: $!";
while (my $lines = <$fh>) {
  chomp $lines;
  if ( $lines =~ m/($patt1.*?on).*($patt2)\w+/g ) {
  my $rep1 = uc ($1);
  my $rep2 = uc ($2);

  # substitute on multiple patterns
  $lines =~ s/($1)\s($2)/$rep1 $rep2/g;
  say $lines;
 }
}
close $fh;
exit;
