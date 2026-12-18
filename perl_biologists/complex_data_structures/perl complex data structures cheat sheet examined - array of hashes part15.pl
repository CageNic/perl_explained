#####################################################################################
# perl complex data structures cheat sheet examined - array of hashes part15        #
#####################################################################################

####################################
# tricks with join, map and slices #
####################################

###########m#######
# array of hashes #
###################


my @aoh = (
           {
			'key1' => 'foo',
			'key2' => 'bar',
			'key3' => 'baz',
			'key4' => 'foobar'
		   },
		  {
			'key1' => 'foobaz',
			'key2' => 'barfoo',
			'key3' => 'barbaz',
			'key4' => 'foobarbaz'
		   }
		  ) ;

##########################################################################################################
# to get a specific hash key value                                                                       #
# using -> dereferencer - even though @aoh = ( ) and not $aoh = [ ]                                      #
# the hash inside {} is a reference regardless whether it is @aoh = ( ) or $aoh = [ ]                    #
#                                                                                                        #
# note the use of join and map - join comes before map - and everyhing is wrapped inside the ( ) of join #
##########################################################################################################

print join ( " " , map { $_->{'key1'} } @aoh ) , "\n" ;

############
# produces #
############
# foo foobaz

################
# or in a loop #
################

foreach my $element (@aoh) {
 print $element->{'key1'} , "\n" ;
}
############
# produces #
############
# foo
# foobaz

###########################
# slice for multiple keys #
###########################

my @slice = ('key1','key3') ;
print join ( " " , map { @$_{@slice} } @aoh ) , "\n" ;

############
# produces #
############
# foo baz foobaz barbaz

##############################
# printing the whole shebang #
##############################

print join ( "=" , map { %$_ } @aoh ) , "\n" ;

############
# produces #
############
# key3=baz=key2=bar=key4=foobar=key1=foo=key4=foobarbaz=key1=foobaz=key3=barbaz=key2=barfoo


