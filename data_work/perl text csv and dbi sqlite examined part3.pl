###############################################
# perl text csv and dbi sqlite examined part3 #
###############################################

#############################################################################################
# script 3 - taking the csv file - making a sqlite database with tables from the csv header #
#############################################################################################

##########################################################################
# change the DROP TABLE IF EXISTS (part2) to CREATE TABLE IF NOT EXIXSTS #
##########################################################################

# note the change of "do" to "prepare" in the create table method
# better method and syntax in this script version

################
# cat data.csv #
################
# ID,text,number
# 1,hello,100
# 2,bok,200
# 3,ciao,300

#!/usr/bin/perl
use strict ;
use warnings ;
use Text::CSV ;
use DBI ;

my $table = "TestTable" ;
my $database = "Test.db" ;

my $file = 'data.csv' ;
die "file supplied does not exist" unless -f $file ;

my $csv = Text::CSV->new({sep_char => ',',binary => 1, decode_utf8 => 1}) ;

#########################################
# connect to the database               #
# database is created if does not exist #
#########################################

my $dbh = DBI->connect( "dbi:SQLite:$database",{ RaiseError => 1}) ;

################################################################
# create the table/fields in database from csv file header row #
################################################################

########################################################################
# change the DROP TABLE IF EXISTS to CREATE TABLE IF NOT EXIXSTS       #
########################################################################

open (my $fh,'<:encoding(utf8)',$file) or die $! ;

# grab the header row (which is an array) and use as database field names

my @fields = @{ $csv->getline($fh) } ;                                           
                                                                                 
push (@fields,"FILE") ;  # FILE not in csv header

##################################################################################
# and we can keep this section of the script (unlike part2 with DROP IF EXISTS)  #
# as it will not create the table if it already exists                           #
##################################################################################
                              
my $sql = "CREATE TABLE IF NOT EXISTS $table (                                                                                                                             
                       $fields[0] char ,                                         
                       $fields[1] char ,                                         
                       $fields[2] char ,                                         
                       $fields[3] char )" ;
                                                                                        
my $sth = $dbh->prepare($sql) ;
$sth->execute() ; 
##################################################################################
$dbh->disconnect ;
exit ;
