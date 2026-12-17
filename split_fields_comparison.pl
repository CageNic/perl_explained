#!/usr/bin/perl
use strict;
use warnings;

# check with -1

print "with split -1" , "\n";

open (my $fh,'<',DATA);
while (my $lines = <$fh>) {
  chomp $lines;

  my @array = split(/,/,$lines, -1);
  print scalar @array , "\n";

}
close $fh;


# check without -1 

print "without split -1" , "\n";

seek(DATA,0,0);
while (my $linez = <DATA>) {
  chomp $linez;

  my @arrayz = split(/,/,$linez);
  print scalar @arrayz , "\n";
}



__DATA__
id,gender,date1,date2
2,M,1900-02-02,1904-02-02
4,F,1902-02-04,
6,M,1908-08-08,
8,F,1908-02-06,1906-08-08
