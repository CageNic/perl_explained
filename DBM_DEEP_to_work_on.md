DBM::Deep is disk-backed, but it can still use RAM

it does not load the entire database into RAM like a typical in-memory hash
data is stored in the DBM::Deep file and accessed as needed
however, it uses buffers/caches and Perl objects in memory, so RAM usage is not independent of database size
writes are persisted to disk, but that doesn't mean every individual write necessarily causes an immediate physical disk write; the OS/filesystem may buffer writes
for a very large database, DBM::Deep can therefore have a much smaller memory footprint than keeping the whole structure in RAM, but you shouldn't assume zero RAM growth

read 1,000,000 lines into a array of hashes structure
there are two separate memory considerations.

if you're doing something like  
```
my $db = DBM::Deep->new("data.db");

my $names = $db->{names};
my @records;

while (<DATA>) {
    push @records, {
        name => ...,
        age  => ...,
        ...
    };
}
```
then DBM::Deep isn't the RAM problem. The @records array containing 1,000,000 Perl hashrefs is  
a million Perl hashes can consume hundreds of MB to multiple GB of RAM, depending heavily on the number and size of fields  

if you need all 1,000,000 records in memory, you can do it, but DBM::Deep won't make that part memory-efficient  
the resulting structure itself lives in RAM:
```
file on disk
   ↓
1,000,000 lines
   ↓
@records
   ├── { ... }
   ├── { ... }
   ├── { ... }
   └── ...
        ↑
      RAM
```  
if you don't actually need all of them simultaneously - recommend processing them one at a time  
```
while (my $line = <FILE>) {
    my $record = parse_line($line);

    # use $record
}
```  
then RAM stays roughly constant regardless of whether the file has 1 million or 100 million lines.

If you need random access to those million records
That's where DBM::Deep could potentially help. Instead of:

my @records;       # potentially huge RAM usage

you could have:

$db->{records}{$id}

and retrieve records as needed from the disk-backed database.

One important caveat: DBM::Deep is not necessarily the fastest choice for a million-record workload. If you describe what the "names" lookup is doing and what you subsequently do with the million records, I can suggest a memory-efficient Perl structure/database design.



You said:

but doesn't this process 1 at a time? while (<DATA>) {
    push @records, {
        name => ...,
        age  => ...,
        ...
    };

ChatGPT said:
Exactly — the file is processed one line at a time. The important distinction is what happens after each line.

while (<DATA>) {
    push @records, {
        name => ...,
        age  => ...,
    };
}

At each iteration:

Perl reads one line from DATA.
Creates one hash.
Pushes that hash reference into @records.
Moves to the next line.
But step 3 means the hash is kept in RAM.

So after 1,000,000 iterations:

line 1     → hash ─┐
line 2     → hash  │
line 3     → hash  │
...              │
line 1,000,000 → hash ┘
                  ↓
              @records
              (RAM)

The hashes don't get freed because @records still references them.

If instead you do:

while (<DATA>) {
    my $record = {
        name => ...,
        age  => ...,
    };

    process($record);
}

then after process($record) finishes and nothing else references $record, Perl can reclaim it. You only have the current record in memory (plus whatever process() retains).

So:

push @records, {...};

= read one at a time, but retain all of them

whereas:

process({...});

= read and process one at a time, then discard

If your ultimate goal is "read 1 million lines, look up something in the DBM::Deep names key, and produce an array of results", the size of that result array is what determines your RAM usage—not the fact that the input has 1 million lines.



You said:

ok expand on this; while (my $line = <FILE>) {
    my $record = parse_line($line);

    # use $record
}

ChatGPT said:
Sure. The key idea is that this is a streaming pattern: you read one line, turn it into one record, use it, then move on.

while (my $line = <FILE>) {
    my $record = parse_line($line);

    # use $record
}

What happens in memory
Suppose your file contains:

John,London,42
Mary,Paris,35
Bob,Berlin,51
...
1,000,000 lines

Perl effectively does:

read line 1
    ↓
create $record
    ↓
use $record
    ↓
$record no longer needed
    ↓
read line 2
    ↓
create $record
    ↓
use $record
    ↓
...

It does not create a million records and then process them.

A realistic example
Say each line contains:

12345|John Smith|London

You could write:

open my $fh, '<', 'input.txt'
    or die "Cannot open input.txt: $!";

while (my $line = <$fh>) {

    chomp $line;

    my $record = parse_line($line);

    print "$record->{name} lives in $record->{city}\n";
}

close $fh;

And:

sub parse_line {
    my ($line) = @_;

    my ($id, $name, $city) = split /\|/, $line;

    return {
        id   => $id,
        name => $name,
        city => $city,
    };
}

At any given point, you have essentially one parsed record in memory.

Adding your DBM::Deep names lookup
This sounds closer to what you're actually trying to do.

Imagine your DBM::Deep database contains:

$db->{names}{12345} = 'John Smith';
$db->{names}{12346} = 'Mary Jones';

Then you can stream your million-line file:

while (my $line = <$fh>) {

    chomp $line;

    my ($id, $value) = split /\|/, $line;

    my $name = $db->{names}{$id};

    # use the name/value here
}

You don't need an array containing all million records.

For example:

while (my $line = <$fh>) {

    chomp $line;

    my ($id, $value) = split /\|/, $line;

    my $name = $db->{names}{$id};

    print "$id: $name = $value\n";
}

The memory usage is approximately:

DBM::Deep file
      │
      │ lookup
      ▼
   one value
      +
 current input line
      +
 current variables

rather than:

DBM::Deep file
      +
1,000,000 Perl hashrefs
      ↓
     RAM

If you need to create an output file
This is particularly efficient:

open my $in,  '<', 'input.txt'
    or die "Cannot open input.txt: $!";

open my $out, '>', 'output.txt'
    or die "Cannot open output.txt: $!";

while (my $line = <$in>) {

    chomp $line;

    my ($id, $value) = split /\|/, $line;

    my $name = $db->{names}{$id};

    print $out join('|', $id, $name, $value), "\n";
}

close $in;
close $out;

Even if input.txt is 10 GB, you're not putting 10 GB into RAM.

One subtle point
This:

my $record = parse_line($line);

creates a Perl data structure, but that's fine. Once the loop moves on, the previous $record can become eligible for cleanup provided you haven't stored it somewhere else.

For example, this destroys the streaming advantage:

my @records;

while (my $line = <$fh>) {
    my $record = parse_line($line);

    push @records, $record;   # retains every record
}

Whereas this remains streaming:

while (my $line = <$fh>) {
    my $record = parse_line($line);

    do_something($record);
}

So the rule of thumb is:

Read → parse → use → discard → read next.

That's the pattern I'd use for your 1,000,000-line file + DBM::Deep names lookup if you don't genuinely need all million records simultaneously.



You said:

yes, but it is traditional that the push function creates a declared data structure inside the main while loop that goes through each line of the file. How else would the data structure be 1) available outside the while loop, and 2) able to be written to a file with DBM::Deep as an array of hashes

ChatGPT said:
Yes — you're right, and I was conflating streaming the input with retaining the resulting data structure.

If your requirement is:

Read the file one line at a time.
Build an array of hashes.
Have that array available after the loop.
Persist that array using DBM::Deep.
then push into an array declared outside the loop is exactly the conventional Perl approach:

my @records;

while (my $line = <$fh>) {
    my $record = parse_line($line);

    push @records, $record;
}

# @records is available here
$db->{records} = \@records;

The important thing is that the file is still processed one line at a time. The memory cost comes from deliberately retaining each resulting hash in @records.

But here's where DBM::Deep changes things
You don't necessarily need to build @records at all.

If your actual objective is:

"I want the final thing to be an array of hashes stored in DBM::Deep."

you can potentially construct the DBM::Deep array directly, one record at a time:

my $db = DBM::Deep->new('data.db');

my $records = $db->{records};

while (my $line = <$fh>) {

    my $record = parse_line($line);

    push @$records, $record;
}

Now the conceptual structure is:

DBM::Deep file
    |
    +-- records
          |
          +-- [0] -> { ... }
          +-- [1] -> { ... }
          +-- [2] -> { ... }
          ...
          +-- [999999] -> { ... }

rather than:

input file
    |
    v
@records in RAM
    |
    v
DBM::Deep

That's potentially much more interesting for your use case.

You're still processing the input one line at a time, but instead of accumulating one million Perl hashes in an ordinary Perl array, you're asking DBM::Deep to maintain the persistent array.

You can even avoid $record
For example:

my $db = DBM::Deep->new('data.db');

while (my $line = <$fh>) {

    chomp $line;

    my ($id, $name, $age) = split /\|/, $line;

    push @{$db->{records}}, {
        id   => $id,
        name => $name,
        age  => $age,
    };
}

That gives you the persistent structure:

$db->{records}[0]{name}
$db->{records}[1]{name}
$db->{records}[2]{name}

etc.

And this is the distinction that matters for your original RAM question: an ordinary Perl @records necessarily retains the million hashes in RAM. A DBM::Deep-backed array is intended to keep the persistent data in its DBM file rather than requiring the entire structure to exist as an ordinary in-memory Perl array.

There are still DBM::Deep caching/buffering and object-overhead considerations, so I wouldn't promise "zero RAM", but you don't need to first construct a 1-million-element normal Perl array just to get an array-of-hashes persisted in DBM::Deep.

If you want, I can show you the exact pattern for reading 1,000,000 lines → looking up $db->{names}{$key} → creating an array-of-hashes directly inside DBM::Deep, including what happens to RAM as the loop progresses.
