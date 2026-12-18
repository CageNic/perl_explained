##############################################################
# perl using a label with next last in a loop examined part1 #
##############################################################

#!/usr/bin/perl
use strict;
use warnings;


my @list = (1..10);

# COUNTER goes after the array and before the while loop

COUNTER:
while (@list) {
 my $item = shift @list;
 chomp $item;
 
 # skip if $item equals 2
 next COUNTER if $item == 2;
 print $item,"\n";

 # break out of loop when $item reached 8
 last COUNTER if $item == 8;
}
exit;
############
# produces #
############
# 1
# 3
# 4
# 5
# 6
# 7
# 8
