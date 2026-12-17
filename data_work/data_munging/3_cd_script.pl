#!/usr/bin/perl
use strict ;
use warnings ;
use Data::Dumper ;

my $string = "The Stones,Sticky Fingers,Virgin,1976" ;

my ($artist,$album,$label,$date) = split (/,/,$string) ;

my %hash ;

# $date is not included in $hash_ref as a key/value
my $hash_ref = {
                'artist' => "$artist" ,
                'album'  => "$album"  ,
                'label'  => "$label"
               } ;

# $date becomes the hash key in the hash of array of hashes
push @{$hash{$date}} , $hash_ref ;

# push an anonymous hash reference to the hash of arrays - undeclared...
# ...to make hash of array of hashes

# but this is inaccurate - as it is using $date from $string - and doesn't have its own date for The Beatles

push @{$hash{$date}} , {'artist' => 'The Beatles' , 'album' => 'Revolver' , 'label' => 'Decca'} ;

# it just adds it to the same $date as $hash_ref
# but if we do this...
# we are physically inserting hash keys to the hash of arrays - which works

push @{$hash{'1977'}} , {'artist' => 'The Beatles' , 'album' => 'Revolver' , 'label' => 'Decca'} ;
push @{$hash{'1977'}} , {'artist' => 'The Who' , 'album' => 'album' , 'label' => 'label'} ;


my %hash2 =    (
                'artist' => "another band" ,
                'album'  => "another album"  ,
                'label'  => "another label"
               ) ;
push @{$hash{'1977'}} , \%hash2 ;
print Dumper (\%hash) ;
exit ;
###############################
$VAR1 = {
          '1977' => [
                      {
                        'album' => 'Revolver',
                        'artist' => 'The Beatles',
                        'label' => 'Decca'
                      },
                      {
                        'album' => 'album',
                        'artist' => 'The Who',
                        'label' => 'label'
                      },
                      {
                        'album' => 'another album',
                        'artist' => 'another band',
                        'label' => 'another label'
                      }
                    ],
          '1976' => [
                      {
                        'album' => 'Sticky Fingers',
                        'artist' => 'The Stones',
                        'label' => 'Virgin'
                      },
                      {                            # the inaccurate entry using $date...
                        'album' => 'Revolver',     # push @{$hash{$date}} , {'album' => 'Revolver' , 
                        'artist' => 'The Beatles', #                         'artist' => 'The Beatles'                                               
                        'label' => 'Decca'         #                         'label' => 'Decca'
                      }                            #                        } ;                      
                    ]
        };
