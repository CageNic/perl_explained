##################################
# perl text csv examined part 11 #
##################################

#######################################
# using Tie::Handle::CSV module part2 #
#######################################

#############################################
# assigning variables to the hash key/value #
# in the while loop                         #
#############################################

#!/usr/bin/perl
use strict ;
use warnings ;
use Tie::Handle::CSV ;

my $outfile = 'basic.csv' 
my $csv = Text::CSV_XS->new(file => 'Header_Row_Tie_Handle.csv',
                             binary => 1,
                             header => 1,
                             csv_parser => $csv
                            ) ;
                             
while (my $csv_line = <$csv_fh>) {
	my $ID      = $csv_line->{ID},
	my $Gender = $csv_line->{Gender}
}
close $csv_fh ;
