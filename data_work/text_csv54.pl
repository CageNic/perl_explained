##################################
# perl text csv examined part 55 #
##################################

############
# DBD::CSV #
############

####################################################
# using DBD::CSV to sort a csv file by two columns #
# using MySQL synatx                               #
####################################################

# using ORDER BY on name order and age order
# no use of; or ||
# list the order of columns
# separated by a comma 

####################
# cat TestData.csv #
####################
# 1,Bob,21,"I like it, and it is good"
# 2,Dave,100,"I think it's good"
# 3,Mary,30,It's a good thing
# 4,Jane,40,X
# 5,Bill,60,X
# 6,Janet,60,hello
# 7,Janet,59,hello
# 8,Bill,59,hi

#!/usr/bin/perl
use strict;
use warnings;
use DBI;
use Text::CSV;

#############################################################################
# Connect to the database - the directory containing our csv files or files #
#############################################################################

# needs undef, undef,
# or "", "", else it does not work

my $dbh = DBI->connect("DBI:CSV:" , undef, undef,
   {
    csv_eol          => "\n",
	f_dir            => ".",
	f_ext            => ".csv/r",
    csv_sep_char     => ",",
    csv_quote_char   => '"',
    csv_escape_char  => '"',
    csv_class        => "Text::CSV",
    csv_null         => 1,
    csv_tables       => {
		info => {
			 file => "TestData.csv"
		     }
		  }
   }
) or die $DBI::errstr;

#######################################################################
# name of table is the name of file - dbi_csv_test - dbi_csv_test.csv #
#######################################################################

$dbh->{csv_tables}->{TestData} = {
  skip_first_row => 0,
  raw_header => 0,
  col_names => ["Id","Name","Age","Comment"]
};

my $sth = $dbh->prepare ("select * from TestData ORDER BY Name ASC, Age ASC") or die "Can't prepare statement: $DBI::errstr";
$sth->execute or die "Can't execute statement: $DBI::errstr";

while ( my @row = $sth->fetchrow_array ) {
    print join(',' => @row), "\n";
}

$sth->finish;
$dbh->disconnect();
############
# produces #
############
# 8,Bill,59,hi
# 5,Bill,60,X
# 1,Bob,21,I like it, and it is good
# 2,Dave,100,I think it's good
# 4,Jane,40,X
# 7,Janet,59,hello
# 6,Janet,60,hello
# 3,Mary,30,It's a good thing
