##################################
# perl text_csv examined part 18 #
##################################

###################################
# perl hash of hashes from a file #
###################################

################################################ 
# comparison to hash of hashes using Text::CSV #
################################################

# taking quoted commas out for testing purposes
# as not using Text::CSV

##########################################################################################################
# we can't use the header row as we can in Text::CSV with 'getline' 'getline_hr' $csv->column_names etc. #
##########################################################################################################

#########################################
# for convenience - skip the header row #
#########################################

# header_row_test.csv
#################################################
# ID,name,address,tel,option                    #
# 1,bob,12 crinkle avenue,0208-765-7656,yes  #
# 2,rita,12, hopper avenue,444-788-7896,no    #
# 3,sue,14 bedford falls,,yes                   #
# 4,steve,twin peaks,09213 777 888,no           #
# 1,bob,12, crinkle avenue,0208-765-7656,yes  #
# 3,sue,14 bedford falls,,yes                   #
#################################################

###############################################
# create a hash of hashes not using Text::CSV #
###############################################

#!/usr/bin/perl
use strict ;
use warnings ;
use Data::Dumper ;
use feature 'say' ;

my %hash ;
my $file = 'header_row_test.csv' ;
open (my $fh,'<',$file) ;

##############################################################
# this removes the first line  - used outside the while loop # 
# much like 'getline' does in Text::CSV                      #
# no need to do a 'next if $. == 1 inside the while loop     #
##############################################################

my $first_line = <$fh> ;

while (my $lines = <$fh>){
	chomp $lines ;
 	my @array = split (/,/ , $lines) ;

       # shift the 1st column off @array - onto scalar $key
       # $key 'ID' is the outer hash key
       # 'name' becomes the 1st array element
       
    my $key = shift @array ;
       
       # when using shift - 1st field goes to $key, 
       # 2nd field of @array then becomes 1st field
      
       # "name" => $array[0] etc. creates the inner hash
       
      $hash{$key} = {
                     "name"    => $array[0] , 
                     "address" => $array[1] ,
                     "tel"     => $array[2] ,
                     "option"  => $array[3]
                    } ;
}
close $fh ;
say Dumper (\%hash) ;

foreach my $key (keys %hash) {
   print "$key\t$hash{$key}->{'name'}\t$hash{$key}->{'address'}\t$hash{$key}->{'tel'}\t$hash{$key}->{'option'}\n" ;
  }
exit ;
############
# produces #
############
 $VAR1 = {
           '4' => {
                    'name' => 'steve',
                    'option' => 'no',
                    'tel' => '09213 777 888',
                    'address' => 'twin peaks'
                  },
           '3' => {
                    'address' => '14 bedford falls',
                    'tel' => '',
                    'option' => 'yes',
                    'name' => 'sue'
                  },
           '2' => {
                    'name' => 'rita',
                    'option' => '444-788-7896',
                    'tel' => ' hopper avenue',
                    'address' => '12'
                  },
           '1' => {
                    'option' => '0208-765-7656',
                    'name' => 'bob',
                    'address' => '12',
                    'tel' => ' crinkle avenue'
                  }
         };

 4       steve   twin peaks      09213 777 888   no
 3       sue     14 bedford falls                yes
 2       rita    12       hopper avenue  444-788-7896
 1       bob     12       crinkle avenue 0208-765-7656


###################################################################################################
# but can we replicate this from Text::CSV in a standard hash creation from within the while loop #
###################################################################################################

# from Text::CSV - "perl text csv examined part16" 

# my %hash ; 
# @hash{@column_header} = @data_fields ;
# $outer_hash{$hash{ID}} = \%hash ;

my $first_line = <$fh> ;
my @header_line = split (/,/,$first_line) ;

while (my $lines = <$fh>){
	chomp $lines ;
	my %inner_hash ;
 	my @array = split (/,/ , $lines) ;
    @inner_hash{@header_line} = @array ;
    
    $outer_hash{$inner_hash{ID}} = \%inner_hash ; # this line...
    
    # ... is equivalent to...
    
    # $hash{$key} = {
    #                 "name"    => $array[0] , 
    #                 "address" => $array[1] ,
    #                 "tel"     => $array[2] ,
    #                 "option"  => $array[3]
    #                } ;
}
close $fh ;
say Dumper (\%outer_hash) ;
########################################################
# doesn't work so well when there are blank fields     #
# and are using $first_line = <$fh>                    #
#               @header_line = split (/,/,$first_line) #
# Text::CSV getline compensates for blank fields       #
########################################################

############
# produces #
############
$VAR1 = {
          '1' => {
                   'tel' => ' crinkle avenue',
                   'name' => 'bob',
                   'address' => '12',
                   'option
' => '0208-765-7656',
                   'ID' => '1'
                 },
          '2' => {
                   'ID' => '2',
                   'option
' => '444-788-7896',
                   'address' => '12',
                   'name' => 'rita',
                   'tel' => ' hopper avenue'
                 },
          '4' => {
                   'name' => 'steve',
                   'tel' => '09213 777 888',
                   'address' => 'twin peaks',
                   'ID' => '4',
                   'option
' => 'no'
                 },
          '3' => {
                   'name' => 'sue',
                   'tel' => '',
                   'address' => '14 bedford falls',
                   'ID' => '3',
                   'option
' => 'yes'
                 }
        };




