##############################################################
# perl using a label with next last in a loop examined part2 #
##############################################################

############################################################################
# an infinite loop that starts again if STDIN is not correct by using redo #
# or exits the loop if STDIN is correct by using last                      #
############################################################################

#!/usr/bin/perl
use strict;
use warnings;

my $value = "hello";
my $question = "What's yer guess?\n";

GUESS_LABEL:

while (1) {
 print $question;
 my $guess = <STDIN>;
 chomp $guess;
 if ($guess =~ /\d+?/) {
	print "Can't be a number - try again\n";
	
	# start loop again
	redo GUESS_LABEL;
}
 elsif ( ($guess =~ /\w+?/) && ($guess ne $value) ) {
  print "Well it is a word - but not this one - try again\n";
  
  # start loop again
  redo GUESS_LABEL;
}
 else {
	  print "Yep - you guessed correctly - see ya\n";
  }
  print "Closing\n";
  
  # break out of loop
  last GUESS_LABEL;
}
exit;
