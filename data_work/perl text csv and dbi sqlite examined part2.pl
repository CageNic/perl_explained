###############################################
# perl text csv and dbi sqlite examined part2 #
###############################################

#############################################################################################
# script 2 - taking the csv file - making a sqlite database with tables from the csv header #
#############################################################################################

#######################################################################
# variation on script 1...adding an extra column (not in the csv file #
#######################################################################

######################################################################
# field name is "File"                                               #
# in another script - insert values - when the csv is looped through #
# each entry will be populated with the file name                    #
######################################################################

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
# delete this section in a second script - as table is already created #
########################################################################

##################################################################################
# keeping this section in second script would delete the table - and recreate it #
##################################################################################

open (my $fh,'<:encoding(utf8)',$file) or die $! ;

# grab the header row (which is an array) and use as database field names        #

my @fields = @{ $csv->getline($fh) } ;                                           #
                                                                                 #
push (@fields,"FILE") ;  # FILE not in csv header                                #
$dbh->do ("DROP TABLE IF EXISTS $table") ;                                       #
my $create_table = qq{                                                           
                       create table $table (                                     
                       $fields[0] char ,                                         
                       $fields[1] char ,                                         
                       $fields[2] char ,                                         
                       $fields[3] char
                                           )                             
                      };                                                         #                                                                                  # 
$dbh->do($create_table);                                                         # 
##################################################################################
$dbh->disconnect ;
exit ;