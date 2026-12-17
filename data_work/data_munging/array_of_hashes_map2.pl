##################################################
# perl array of hashes / hash of array of hashes #
# using map to transform data                    #
##################################################

#!/usr/bin/perl
use strict ;
use warnings ;
use feature 'say' ;

my @AoH = (
	   {
            'key1' => 'value1' ,
	    'key2' => 'value2' ,
	    'key3' => 'value3' 
           } ,
      	   {
            'key1' => 'value4' ,
	    'key2' => 'value5' ,
            'key3' => 'value6'
           }
	 ) ;
say map { "$_->{key1}  $_->{key2} $_->{key3}" } @AoH ;


my %HoAoH = (
             Level1 => [
	               {
                        'key1' => 'value1' ,
	                'key2' => 'value2' ,
	                'key3' => 'value3' ,
                       } ,
      	              {
                        'key1' => 'value4' ,
	                'key2' => 'value5' ,
                        'key3' => 'value6' ,
                      }
                     ] ,
             Level2 => [
                        {
		        'key1' => 'X' ,
                        'key2' => 'Y' ,
                        'key3' => 'Z' ,
                        }
                       ] ,
	     ) ;

say '' ;
say map { "$_->{key1} $_->{key2}" } @{ $HoAoH{Level2} } ;
say'' ;

foreach my $array_name (keys %HoAoH) {
	say $array_name ;
	say map { "$_->{key1} $_->{key2}" } @{ $HoAoH{$array_name} }  ;
	}
