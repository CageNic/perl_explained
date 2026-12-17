##################################
# perl text csv examined part 42 #
##################################

# Text::CSV::Slurp can be used to create complex data structures from files
# and files from complex data structures

# printing an array of hashes as .csv file
			  
#!/usr/bin/perl
use strict ;
use warnings ;
use Text::CSV::Slurp ;

my $aoh_ref = [
                 {
				  'day'   => 'Mon' ,
				  'week'  => 2 ,
				  'month' => 7 ,
				  'year'  => 'years ago'
			     } ,
			     {
				  'day'   => 'Tues' ,
				  'week'  => 3 ,
				  'month' => 8 ,
				  'year'  => 'years ago'
				 }
			     ] ;

my $slurp = Text::CSV::Slurp->new() ;
my $csv   = $slurp->create( input => $aoh_ref , field_order => ['day','week','month','year'] ) ;
print $csv , "\n" ;
exit ;
############
# produces #
############
# day,month,week,year
# Mon,7,2,"years ago"
# Tues,8,3,"years ago"

#########################################################
# we add the field order function to print in key order #
#########################################################

my $slurp = Text::CSV::Slurp->new() ;
my $csv   = $slurp->create( input => $aoh_ref , field_order => ['day','week','month','year'] ) ;
print $csv , "\n" ;
exit ;

############
# produces #
############
# day,week,month,year
# Mon,2,7,"years ago"
# Tues,3,8,"years ago"



