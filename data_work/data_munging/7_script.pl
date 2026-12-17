################################
# perl data munging exercise 7 #
################################

#################################
# perl array of hashes map sort #
#################################

# quicker than sorting in the for / foreach loop
# aim to have the array of hashes in a sorted order
# before looping across it

# from data munging with perl - pages 44-45

###########################################################################
# array of hashes has year in no specific order                           #
# there are 2 entries of 1971                                             #
# the year isn't always in the same position in each hash                 #
# that is not important as it is the hash key and not any array positions #
# that are being used                                                     #
###########################################################################

#!/usr/bin/perl
use strict ;
use warnings ;
use feature 'say' ;
use Data::Dumper ;

my @CDs = (
	   {
            'artist' => 'Bowie' ,
            'title'  => 'Ziggy Stardust' ,
	    'year'   =>  1972
            } ,
            {
            'year'   =>  1971   ,
            'artist' => 'Bowie' ,
            'title'  => 'Hunky Dory'
             } ,
             {
            'artist' => 'Bowie' ,
            'year'   =>  1974   ,
            'title'  => 'another album'
            } ,
            {
            'artist' => 'Bowie' ,
            'year'   =>  1971   ,
            'title'  => 'an album'
             } ,

           ) ;
###############
# an overview #
###############

#################################################################################
# simplified loop - get to the hash inside the array - entire hash dereferenced #
#################################################################################

for (@CDs) {
	say join ( ' ' , %{$_} ) ; 
	}
############
# produces #
############
# artist Bowie title Ziggy Stardust year 1972
# artist Bowie title Hunky Dory year 1971
# artist Bowie title another album year 1974
# artist Bowie title an album year 1971

for (@CDs) {
	say "$_->{year}\t$_->{artist}\t$_->{title}"           ;
	}
############
# produces #
################################
# 1972	Bowie	Ziggy Stardust #
# 1971	Bowie	Hunky Dory     #
# 1974	Bowie	another album  #
# 1971	Bowie	an album       #
################################

########################################
# STEP1 - re-shape the array of hashes #
########################################

##################################################
# map the $_ of @CDs - the whole array of hashes #
# to the year key of the array of hashes         #
# which creates an array of array                #
#                  array of array of hashes      #
##################################################

my @CDs_and_year = map { [ $_->{year} , $_ ] } @CDs ;
say Dumper (\@CDs_and_year) ;

############
# produces #
############
# $VAR1 = [
#          [
#            1972,
#            {
#              'artist' => 'Bowie',
#              'title' => 'Ziggy Stardust',
#              'year' => 1972
#            }
#          ],
#          [
#            1971,
#            {
#              'artist' => 'Bowie',
#              'title' => 'Hunky Dory',
#              'year' => 1971
#            }
#          ],
#          [
#            1974,
#            {
#              'artist' => 'Bowie',
#              'title' => 'another album',
#              'year' => 1974
#            }
#          ],
#          [
#            1971,
#            {
#              'artist' => 'Bowie',
#              'title' => 'an album',
#              'year' => 1971
#            }
#          ]
#        ];


#########################################################################
# STEP2 - sort this new array by the 1st element in the array of arrays #
# i.e. the year                                                         #
# the hash would be the 2nd element in the array of array of hashes     #
#########################################################################

my @sorted_CD_and_year = sort { $a->[0] <=> $b->[0] } @CDs_and_year ;
say Dumper (\@sorted_CD_and_year) ;

############
# produces #
############
# $VAR1 = [
#          [
#            1971,
#            {
#              'artist' => 'Bowie',
#              'title' => 'Hunky Dory',
#              'year' => 1971
#            }
#          ],
#          [
#            1971,
#            {
#              'artist' => 'Bowie',
#              'title' => 'an album',
#              'year' => 1971
#            }
#          ],
#          [
#            1972,
#            {
#              'artist' => 'Bowie',
#              'title' => 'Ziggy Stardust',
#              'year' => 1972
#            }
#          ],
#          [
#            1974,
#            {
#              'artist' => 'Bowie',
#              'title' => 'another album',
#              'year' => 1974
#            }
#          ]
#        ];

###################################################################################
# STEP3 - extracting the sorted array of hashes from the array of array of hashes #
###################################################################################

###################################################################
# now we have the array of array of hashes in order               #
# by means of sorting on the array element inside the outer array # 
# which in turn...sorts the hash key 'year' in the data structure #
###################################################################

#============================================================================#
# so we need a method of extracting the array of hashes from the outer array #
#============================================================================#
#============================================================================#
# the hash is the 2nd element of each array inside the outer array           #
#============================================================================#

#########################################################
# putting the data structure back to an array of hashes #
#########################################################

my @CDs_sorted_by_year = map { $_->[1] } @sorted_CD_and_year ;
say Dumper (\@CDs_sorted_by_year) ;

############
# produces #
############
# $VAR1 = [
#          {
#            'artist' => 'Bowie',
#            'title' => 'Hunky Dory',
#            'year' => 1971
#          },
#          {
#            'artist' => 'Bowie',
#            'title' => 'an album',
#            'year' => 1971
#          },
#          {
#            'artist' => 'Bowie',
#            'title' => 'Ziggy Stardust',
#            'year' => 1972
#          },
#          {
#            'artist' => 'Bowie',
#            'title' => 'another album',
#            'year' => 1974
#          }
#        ];

##################################################################
# a loop on the array of hashes that hold the data in sort order #
##################################################################

for (@CDs_sorted_by_year) {
	say "$_->{year}\t$_->{title}\t$_->{artist}" ;
	}
exit ;
############
# produces #
###############################
# 1971	Hunky Dory	Bowie #
# 1971	an album	Bowie #
# 1972	Ziggy Stardust	Bowie #
# 1974	another album	Bowie #
###############################
