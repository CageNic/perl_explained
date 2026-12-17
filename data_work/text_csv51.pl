##################################
# perl text csv examined part 52 #
##################################

# binding columns

# cat cities.txt
# id;name;city
# 1;name;london
# 5;testname;newyork
# 7;users;amsterdam
# 8;test1234;eindhoven

#############################################
# bind columns works faster than getline_hr #
#############################################

use strict;
use warnings;
use Text::CSV ;
use Data::Dumper ;

my $file = 'cities.txt';
my $csv = Text::CSV->new({
    'quote_char'  => '',
    'escape_char' => '',
    'sep_char'    => ";",
    'binary'      => 1
});

##################################################
# version 1 - bind, open file, loop through file #
##################################################

##########################################
# note the use of scalars are referenced #
##########################################

# bind columns as scalars
# bind before the file is open

$csv->bind_columns (
                \my $id,
                \my $name,
                \my $city);

open (my $fh, "<", $file) ;
while($csv->getline($fh)){
 print "$id $name $city" , "\n" ;
}
close $fh ;

################################################################################################
# version 2 - open file, grab header to an array - bind from that array after the file is open #
################################################################################################

###############################################################################
# note the de-reference of @{$row}{@cols}                                     #
# but is also referenced - \@{$row}{@cols} for the purpose of binding columns #
###############################################################################

# bind columns as an array
# array from $csv->getline after the file is open
# create an array of hashes within the loop

my $csv_2 = Text::CSV->new({
    'quote_char'  => '',
    'escape_char' => '',
    'sep_char'    => ";",
    'binary'      => 1
});

open (my $io, "<", $file) ;
my @cols = @{$csv_2->getline ($io)};
my $array = [] ;
my $row = {};

$csv_2->bind_columns (\@{$row}{@cols});

while ($csv_2->getline ($io)) {	
 print $row->{name} , "\n" ;
 push (
        @{$array} ,{
	                $cols[0] => $row->{id}   ,
	                $cols[1] => $row->{name} ,
	                $cols[2] => $row->{city}
	              }  
	  ) ;
}
close $io ;
print Dumper ($array) ;
############
# produces #
############
# id name city
# 1 name london
# 5 testname newyork
# 7 users amsterdam
# 8 test1234 eindhoven

# name
# testname
# users
# test1234

# $VAR1 = [
#          {
#            'city' => 'london',
#            'id' => '1',
#            'name' => 'name'
#          },
#          {
#            'name' => 'testname',
#            'city' => 'newyork',
#            'id' => '5'
#          },
#          {
#            'name' => 'users',
#            'id' => '7',
#            'city' => 'amsterdam'
#          },
#          {
#            'id' => '8',
#            'city' => 'eindhoven',
#            'name' => 'test1234'
#          }
#        ] ;
