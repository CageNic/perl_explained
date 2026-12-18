################################
# while_glob_push_ftp_examined #
################################

#############################################
# file rename - push new file name to array #
# loop through array in FTP script          #
#############################################

#############################################
# glob through files                        #
# create new file name                      #
# copy original file name to new file name  #  
# push the new file names to an array       #    
# loop through that array in an FTP script  #
#############################################

#!/usr/bin/perl
use strict ;
use warnings ;
use File::Copy ;
use Net::FTP ;

my @files ;
my $host = "xxxx" ;
my $user = "xxxx" ;
my $pwd = "xxxx" ;
my $path = "xxxx" ;

my $studyid = "xxxx" ;

#### start the glob ####

while ( my $files = glob ("*.zip") ) {
my @array = split (/\./,$files) ;

# concatenate the new file so it appears as $studyid_$array[0].image.zip

my $newfile = "$studyid"."_"."$array[0].image.zip" ;
copy ($files,$newfile) ;
push (@files,$newfile) ; # push to array so elements of array (@files) can use ftp
}
# close the while loop / glob

# start the ftp script with an if condition

if ( my $ftp = Net::FTP->new($host) ) {
	print "Logging into $host as user $user\n" ;
	$ftp->login($user,$pwd) or die "Could not login" ; # close if condition if cannot login
	$ftp->pasv() ;
	print "Changing directory to $path\n" ;
	$ftp->cwd($path) or die "Could not cwd $path" ;
	$ftp->binary ; # set to binary as the files inside the zip are image files
                       # if they were text files it would be 
                       # $ftp->ascii
foreach my $file (@files) {
	if (-e $file) { # if file exists
	print "Downloading file: $file\n" ;
	$ftp->put($file) ;
	}
	else {
	print "no files found\n" ;
	}
	}
$ftp->close() ; # close ftp script
} # close the if condition
exit ;
