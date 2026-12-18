
####################################
# perl hash slices examined part14 #
####################################

# can add to a hash with hash slices

my %hash = (
             "key1" => "val1"
		   ) ;
###############################		   
# conventional adding to hash #
###############################

$hash{'key2'}="val2" ;
$hash{'key3'}="val3" ;

####################
# can be shortened #
####################

( $hash{'key4'} , $hash{'key5'} , $hash{'key6'} ) = ( "val4" , "val5" , "val6" ) ;

###########################################
# but this is too long - use a hash slice #
###########################################

@hash{"key7","key8","key9"} = (val7,val8,val9) ;
@hash{"key10","key11","key12"} = qw(key10 key11 key12) ;

foreach my $element (keys %hash)
{
 print "$element\t$hash{$element}\n" ;
}
exit ;
############
# produces #
############
key11	key11
key5	val5
key1	val1
key9	val9
key12	key12
key8	val8
key7	val7
key10	key10
key2	val2
key3	val3
key6	val6
key4	val4




