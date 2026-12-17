##################################
# perl text csv examined part 54 #
##################################

############
# DBD::CSV #
############

####################
# cat TestData.csv #
####################
# 1,Bob,21,"I like it, and it is good"
# 2,Dave,100,"I think it's good"
# 3,Mary,30,It's a good thing
# 4,Jane,40,X
# 5,Bill,60,X
# 6,Janet,60,hello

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

# TestData.csv has no header
# create one using col_names

# skip_row_header only set to true if want to skip it
# raw_header allows for dots to be inlcuded in column names of header row
# avoid using them in the first place
# if there are any and raw_header is true - it turns the dots into underscores

$dbh->{csv_tables}->{TestData} = {
  skip_first_row => 0,
  raw_header => 0,
  col_names => ["Id","Name","Age","Comment"]
};

my $sth = $dbh->prepare ("select * from TestData") or die "Can't prepare statement: $DBI::errstr";
$sth->execute or die "Can't execute statement: $DBI::errstr";

##################################################################
# getting a count of rows returned based on whats in the prepare #
##################################################################

while (my @row = $sth->fetchrow_array) {
  print join (',' => @row);
  print "\n";
}

print $sth->rows , " rows retrieved";
print "\n\n";
die $sth->errstr if $sth->err;

############################################################
# when not using a while loop with array or arrayref       #
# don't need $sth->rows to count rows returned             #
# dump_results does it for you                             #
# as well as returning the data based on what's in prepare #
############################################################

# WHERE Id is greater than 4

$sth = $dbh->prepare ("select * from TestData WHERE Id > ?") or die "Can't prepare statement: $DBI::errstr";
$sth->execute(4) or die "Can't execute statement: $DBI::errstr";

$sth->dump_results;

$sth->finish;
$dbh->disconnect();

############
# produces #
############
# 1,Bob,21,I like it, and it is good
# 2,Dave,100,I think it's good
# 3,Mary,30,It's a good thing
# 4,Jane,40,X
# 5,Bill,60,X
# 6,Janet,60,hello
# 6 rows retrieved

# '5', 'Bill', '60', 'X'
# '6', 'Janet', '60', 'hello'
# 2 rows

