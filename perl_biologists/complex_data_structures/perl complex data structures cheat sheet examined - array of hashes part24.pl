##############################################################################
# perl complex data structures cheat sheet examined - array of hashes part24 #
############################################################################## 

#########################################################################################
# hash of array of hashes to array of hashes using a slice to represent outer hash keys #
#########################################################################################

# in part 5 we had this data structure...

#!/usr/bin/perl
use strict;
use warnings;
use Data::Dumper;
use feature 'say';


my $hash = {
	     data_1 => [
	              {
				   name => 'ABC',
				   id   => 123,
				   },
				  {
				   name => 'PQR',
				   id   => 456,
				   },
				  {
				   name => 'XYZ',
				   id   => 789
				   }
				 ],
		 data_2 => [
	              {
				   name => 'XXX',
				   id   => 123,
				   },
				  {
				   name => 'YYY',
				   id   => 456,
				   },
				  {
				   name => 'ZZZ',
				   id   => 789
				   }
				 ]
		  };

# first - we create a slice to cater for the outer key names...

my @slice = qw(data_1 data_2);

# then - loop over the @slice array...
# where element is the inner hash
# and push the inner hash to the array

my @aoh;
foreach my $element ( @slice ) {
	push ( @aoh , @{$hash->{$element}} ) 
  }
say Dumper (\@aoh);

############
# produces #
############
# $VAR1 = [
#          {
#            'name' => 'ABC',
#            'id' => 123
#          },
#          {
#            'name' => 'PQR',
#            'id' => 456
#          },
#          {
#            'id' => 789,
#            'name' => 'XYZ'
#          },
#          {
#            'name' => 'XXX',
#            'id' => 123
#          },
#          {
#            'id' => 456,
#            'name' => 'YYY'
#          },
#          {
#            'name' => 'ZZZ',
#            'id' => 789
#          }
#        ];
