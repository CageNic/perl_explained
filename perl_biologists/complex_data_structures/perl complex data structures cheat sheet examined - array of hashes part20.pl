##############################################################################
# perl complex data structures cheat sheet examined - array of hashes part20 #
##############################################################################

###################
# array of arrays #
###################

#!/usr/bin/perl
use strict;
use warnings;
use feature 'state';

my @arr = (
           [2,4,6,8,undef,''],
           [3,6,9,12,'',undef],
           [4,8,12,16,undef,""],
           [5,10,15,20,"0",undef]
          );

sub _running_total {
  state $running_total = 0;
  my $total = 0;
  
  # my $numbers = shift @_;
  my ($numbers) = @_;
  $total += $_ ||= 0 for @$numbers;
  
  $running_total += $total ||= 0;
  
  return $total, $running_total;
}

foreach my $element ( @arr) {
  my ($total,$running_total) = _running_total($element);
  print "Total = $total , running total = $running_total";
  print "\n";
}

print "\n";

foreach (@arr) {
	print "@$_" , "\n";
}

print "\n";

#######################################
# get the first element of each array #
# moving downwards rather than across #
#######################################

foreach (@arr) {
	print "@$_[0]";
	print "\n";
}

print "\n";

#######################################
# get the first element of each array #
# moving downwards rather than across #
# sum the first element               #
#######################################

my $count = 0;
foreach (@arr) {
	$count += @$_[0];
	
	print "First element - @$_[0]";
	print "\n";
}
print "First element count  - $count";
print "\n\n";

###############################################################
# an alternate way of doing the above @$_[0]                  #
# is with shift                                               #
# which takes off the first element of each array as it loops #
###############################################################

my $count = 0;
foreach (@arr) {
	my $first_element = shift @$_;
	$count += $first_element;
	
	print "First element - $first_element";
	print "\n";
}
print "First element count  - $count";
print "\n\n";

###########################
# emulates the subroutine #
###########################

my $grand_total   = 0;
my $running_sum = 0;

foreach (@arr) {
  my $individual_arr_total = 0;
  
  
  $individual_arr_total += $_ foreach @$_;
  $running_sum += $individual_arr_total;
  $grand_total += $running_sum;
  print "Sum for this array - @$_ - is $individual_arr_total - "
       ."Running sum for arrays is - $running_sum";
       
  print "\n";
 }
 
 print "Grand Total across all arrays is $grand_total";
 print "\n";
 ############
 # produces #
 ############
Sum for this array - 4 6 8 0 0 - is 20 -    Running sum for arrays is - 20
Sum for this array - 6 9 12 0 0 - is 30 -   Running sum for arrays is - 50
Sum for this array - 8 12 16 0 0 - is 40 -  Running sum for arrays is - 90
Sum for this array - 10 15 20 0 0 - is 50 - Running sum for arrays is - 140
Grand Total across all arrays is 140

