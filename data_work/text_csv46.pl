##################################
# perl text csv examined part 47 #
##################################

############
# DBD::CSV #
############

####################
# cat DataFile.csv #
####################
# Name,Number,Rank,Division
# Rob,1,Boss,Ace Club
# Mike,2,Deputy,Best Club
# Dave,3,Guvnor,B Club
# Jim,4,Lad,Z Club

#!/usr/bin/perl
use strict;
use warnings;
use DBI;
use Text::CSV ;

my $dbh = DBI->connect("dbi:CSV:", undef, undef, {
    f_dir            => ".",
    f_ext            => ".csv/r",
    f_lock           => 2,
    csv_eol          => "\n",
    csv_sep_char     => ",",
    csv_quote_char   => '"',
    csv_escape_char  => '"',
    csv_class        => "Text::CSV",
    csv_null         => 1,
    csv_tables       => {
        info => {
            file => "DataFile.csv"
        }
    },  
}) or die $DBI::errstr;

###############################################################
# name of table is the name of file - DataFile.csv - DataFile #
##############################################################

$dbh->{csv_tables}->{DataFile} = {

  ################################################
  # skip first row as data - as it is header row #
  ################################################
  
skip_first_row => 0,

  ####################################################
  # option to change column names from those in file #
  ####################################################
  # col_names => ["a","b","c","d"],
  raw_header => 1,
};

 ##############################################
 # one off update where no place holders used #
 ##############################################

 # overwrite - update a name with another name

# $dbh->do (" UPDATE DataFile SET Name = 'Gonzo' WHERE Name = 'Rob' ");

#########################################
# update a name based on another column #
#########################################

$dbh->do (" UPDATE DataFile SET Name = 'Gillie' WHERE Number = 2 ");

################################################
# update name or names - setting place holders #
# using prepare                                #
################################################

my $sth = $dbh->prepare ("UPDATE DataFile SET Name = ? WHERE Number = ?");
$sth->execute ("Zvonimir", 3);

$sth = $dbh->prepare ("select * from DataFile");
$sth->execute;
while (my @row = $sth->fetchrow_array) {
	print join ("," =>  @row)  ;
	print "\n" ;
  }
$sth->finish ;
$dbh->disconnect() ;
############
# produces #
############
# Gonzo,1,Boss,Ace Club
# Gillie,2,Deputy,Best Club
# Zvonimir,3,Guvnor,B Club
# Jim,4,Lad,Z Club
