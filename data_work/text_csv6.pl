################################
# perl text csv examined part7 #
################################

# using Text::CSV
# note the *STDOUT when not using a file handle to print to a file
# removing new lines even when blank to join quoted fields
# remove carraige returns first
# doesn't work if the string/field isn't quoted



#######################################################################################
# cat new_line_test.csv                                                               #
#######################################################################################
# 1,"this is a line where it continues after a carraige newline, emptyline etc.       #
# here we go again                                                                    #
#                                                                                     #
# and here we stop"                                                                   #
# 2,"do do do dah dah dah"                                                            #
# 3,"is all I want                                                                    #
#                                                                                     #
# to                                                                                  #
#                                                                                     #
# say to you"                                                                         #
# 4, just say no to                                                                   #
# the lies                                                                            # 
#                                                                                     #
# that reach us                                                                       #
#######################################################################################

#!/usr/bin/perl
use strict ;
use warnings ;
use Text::CSV ;
use Data::Dumper ;


my $csv = Text::CSV->new (
                          {
                           binary => 1     ,
                           sep_char => ',' ,
                           eol => $/       ,            
                          }
                          ) ;

open (my $fh,'<','new_line_test.txt') ;

while (my $array = $csv->getline($fh)) {
    $array->[1] =~ s/\n+/ /g;
    $csv->print(*STDOUT, $array);
}
############
# produces #
############
# 1,"this is a line where it continues after a carraige newline, emptyline etc. here we go again and here we stop"
# 2,"do do do dah dah dah"
# 3,"is all I want to say to you"
# 4," just say no to"
# "the lies",
# ,
# "that reach us",