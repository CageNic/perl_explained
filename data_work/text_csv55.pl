##################################
# perl text csv examined part 56 #
##################################

# create a database
# insert csv into database

########################################
# create the database with schema file #
########################################

# cat staff.DBI.schema.sql
# CREATE TABLE staff (
# StaffID   INTEGER PRIMARY KEY AUTOINCREMENT,
# FirstName TEXT(15) NOT NULL,
# LastName  TEXT(15) NOT NULL,
# Address   TEXT(30),
# City      TEXT(15),
# Province  TEXT(3),
# Position  TEXT(20) NOT NULL,
# Wage      INTEGER  NOT NULL
# );

#!/usr/bin/perl
use strict;
use warnings;
use DBI;

# note autoincrement doesn't need to be declared in the script as a value
# as long as it is set correctly in the schema - it auto inserts into the database

#+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
# AutoCommit => 1                                        #
# can't use AutoCommit => 0 unless using commit rollback #
#++++++++++++++++++++++++++++++++++++++++++++++++++++++++#

##########
# insert #
##########

#---------------------------#
# insert using placeholders #
#---------------------------#

#------------------------------------------------------------------------------------------------#
# note - needs the undef before the variables... as the varaiables are read in as a hash ref     #
# the undef is actually the place of a hash-reference providing parameters to this specific call #
# similar to the attributes passed to the connect                                                #
#------------------------------------------------------------------------------------------------#

my $driver   = 'SQLite';
my $database = 'staff.db';

my $dbh = DBI->connect("dbi:$driver:dbname=$database",undef,undef,{ AutoCommit => 0 }) or die "Failed to connect to dbi: $DBI::errstr";

my $insert_fname    = 'Jane';
my $insert_lname    = 'Smith';
my $insert_position = 'BUILDER';
my $wage            = 40000;

$dbh->do( "INSERT INTO staff (Firstname, Lastname, Position, Wage) VALUES (?, ?, ?, ?)", undef, $insert_fname, $insert_lname, $insert_position, $wage  )
or die "Failed to insert row: " . $dbh->errstr;

#-------------------------------#
# insert not using placeholders #
# no need for undef             #
#-------------------------------#

$dbh->do( "INSERT INTO staff (Firstname,Lastname,Position,Wage) VALUES ('Mary', 'Doe', 'Engineer', 60000)" )
or die "Failed to insert row: " . $dbh->errstr;

# check the database...

# note...

# When using fetchrow_arrayref the same piece of memory is used for each fetch. Thus the
# following won’t work as you might think:

######################
# THIS WILL NOT WORK #
######################

# my @stored_data;
# while(my $result = $sth->fetchrow_arrayref) {
# push @stored_data, $result;
# }

# Instead you must copy the data yourself

###################
# DO THIS INSTEAD #
###################

# my @stored_data;
# while(my $result = $sth->fetchrow_arrayref) {
# push @stored_data, [@$result];
# }

# you can also use Storable’s dclone to make this a little nicer
# dclone provides a deep copy of a structure. 

#####################
# THIS IS ALSO GOOD #
#####################

use Storable qw(dclone);
use Data::Dumper;
use Text::CSV;

my $sth = $dbh->prepare("SELECT FirstName, LastName FROM staff") or die $dbh->errstr;
$sth->execute() or die $dbh->errstr;

my @stored_data;

while(my $result = $sth->fetchrow_arrayref) {
push @stored_data, dclone $result;
}
print Dumper (\@stored_data);

############
# produces #
############
# $VAR1 = [
#           [
#             'Mary',
#             'Doe'
#           ],
#           [
#             'Jane',
#             'Smith'
#           ]
#         ];

########################
# insert csv from file #
########################

# use prepare rather than do for the insert
# use a HERE doc

# ensure no header row -or this would be a line of data

# cat test1.csv
# Jim,Smith,10 Blob Street,Whoville,,Boss,10000
# Dave,Jones,20 Scotts Close,Greenford,,Deputy Boss,20000

$sth = $dbh->prepare(<<'SQL');
INSERT INTO staff (Firstname, Lastname, Address, City, Province, Position, Wage)
VALUES (?, ?, ?, ?, ?, ?, ?)
SQL

my $csv = Text::CSV->new;
open my $fh, "<", "test1.csv";
while(my $row = $csv->getline($fh)) {
    $sth->execute(@$row);
}
$csv->eof;
close $fh;

$sth->finish;    
$dbh->commit;
