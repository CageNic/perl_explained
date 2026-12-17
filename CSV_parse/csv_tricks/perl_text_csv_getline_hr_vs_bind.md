
The "getline_hr" and "column_names" methods work together to allow you to have rows returned as hashrefs  
You must call "column_names" first to declare your column names  
```
$csv->column_names (qw( code name price description ));  
$hr = $csv->getline_hr ($fh);  
print "Price for $hr->{name} is $hr->{price} EUR\n";  
```

"getline_hr" will croak if called before "column_names"  

Note that "getline_hr" creates a hashref for every row and will be much slower than the combined use of "bind_columns" and "getline" but still offering the same easy to use hashref inside the loop:  
```
my @cols = @{$csv->getline ($fh)};
$csv->column_names (@cols);
while (my $row = $csv->getline_hr ($fh)) {
    print $row->{price};
    }
```  
Could easily be rewritten to the much faster:  
```
my @cols = @{$csv->getline ($fh)};
my $row = {};
$csv->bind_columns (\@{$row}{@cols});
while ($csv->getline ($fh)) {
    print $row->{price};
    }
```
