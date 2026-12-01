
In Perl's LWP::UserAgent, the term content-reference feature can refer to several related ways of handling HTTP request and response content using references, particularly callbacks and file handles. The most useful examples involve:

:content_cb — pass a code reference to process response data in chunks.

:content_file — save response content directly to a file.

HTTP::Request content as a code reference — generate request-body content incrementally.

request() and simple_request() — supply a callback reference for streaming response data.

The official LWP::UserAgent documentation  describes these request and response handling options. 


MetaCPAN
+1
1. Capture response content using a callback reference
Pass a reference to a subroutine through :content_cb. LWP calls the subroutine as response chunks arrive.


perl
use strict;
use warnings;
use LWP::UserAgent;

my $ua = LWP::UserAgent->new(timeout => 15);

my $content = '';

my $response = $ua->get(
    'https://example.com/',
    ':content_cb' => sub {
        my ($chunk, $res) = @_;
        $content .= $chunk;
    },
    ':read_size_hint' => 8192,
);

if ($response->is_success) {
    print "Received ", length($content), " bytes\n";
    print $content;
} else {
    die "Request failed: ", $response->status_line, "\n";
}
How it works:

sub { ... } creates an anonymous subroutine.

sub { ... } passed as an argument is a code reference.

$chunk contains the current piece of the response body.

:read_size_hint suggests a chunk size; it is not a guarantee of exact chunk lengths.

This is useful when you want to inspect, transform, or count incoming content as it arrives. Note that accumulating chunks in $content still stores the entire response in memory.

2. Save response content directly to a file
Use :content_file when you want to download a file without accumulating its body in a Perl scalar.


perl
use strict;
use warnings;
use LWP::UserAgent;

my $ua = LWP::UserAgent->new(timeout => 30);

my $response = $ua->get(
    'https://example.com/',
    ':content_file' => 'download.html',
);

if ($response->is_success) {
    print "Saved response to download.html\n";
} else {
    die "Download failed: ", $response->status_line, "\n";
}
This approach is useful for downloading large documents or files. LWP writes the response content to the specified file instead of storing the complete successful response body in the response object. 


perldoc.jp
+1
3. Stream response chunks to a file using a code reference
You can combine a callback with a file handle to process the response incrementally, without retaining the entire response in memory.


perl
use strict;
use warnings;
use LWP::UserAgent;

my $output = 'response.bin';

open my $fh, '>:raw', $output
    or die "Cannot open $output: $!";

my $ua = LWP::UserAgent->new(timeout => 30);

my $response = $ua->get(
    'https://example.com/',
    ':content_cb' => sub {
        my ($chunk, $res) = @_;
        print {$fh} $chunk
            or die "Write failed: $!";
    },
    ':read_size_hint' => 16384,
);

close $fh or die "Close failed: $!";

if ($response->is_success) {
    print "Response saved to $output\n";
} else {
    die "HTTP request failed: ", $response->status_line, "\n";
}
Why use this approach?

The callback processes one chunk at a time.

The :raw file mode avoids text-mode transformations of binary data.

Memory usage does not grow with the entire response size.

For production code, consider writing to a temporary file and renaming it only after a successful response, so a failed download doesn't leave a partial file at the final destination.

4. Provide the response callback to request()
The callback feature also works when you construct an HTTP::Request explicitly. This is useful when you need more control over the HTTP method, headers, or request object.


perl
use strict;
use warnings;
use LWP::UserAgent;
use HTTP::Request;

my $ua = LWP::UserAgent->new(timeout => 15);

my $req = HTTP::Request->new(
    GET => 'https://example.com/'
);

$req->header('Accept' => 'text/html');

my $bytes = 0;

my $response = $ua->request(
    $req,
    sub {
        my ($chunk, $res) = @_;
        $bytes += length($chunk);
        print "Received chunk: ", length($chunk), " bytes\n";
    },
    8192,
);

if ($response->is_success) {
    print "Total bytes received: $bytes\n";
} else {
    die "Request failed: ", $response->status_line, "\n";
}
Here, the second argument to request() is a callback reference, and the third argument is the suggested chunk size. This is the positional-argument alternative to using :content_cb with get(). 


MetaCPAN
+1
5. Generate request-body content using a code reference
A less commonly used feature is supplying a code reference as the request's content. LWP invokes the callback repeatedly to obtain pieces of the outgoing request body. Returning an empty string signals that there is no more content. 


perldoc.jp
+1

perl
use strict;
use warnings;
use LWP::UserAgent;
use HTTP::Request;

my @chunks = (
    '{"event":"start",',
    '"source":"perl",',
    '"status":"ok"}',
);

my $index = 0;

my $req = HTTP::Request->new(
    POST => 'https://httpbin.org/post'
);

$req->header('Content-Type' => 'application/json');

$req->content(sub {
    return '' if $index >= @chunks;
    return $chunks[$index++];
});

my $ua = LWP::UserAgent->new(timeout => 15);
my $response = $ua->request($req);

if ($response->is_success) {
    print $response->decoded_content, "\n";
} else {
    die "POST failed: ", $response->status_line, "\n";
}
This example demonstrates the difference between two types of callbacks:

Response callback: receives chunks from the server.

Request content callback: supplies chunks for the outgoing request body.

The example illustrates the API; whether a particular server accepts the request depends on its endpoint and HTTP requirements.

6. Process response content incrementally without saving it
For example, you can count occurrences of a string while downloading a document.


perl
use strict;
use warnings;
use LWP::UserAgent;

my $ua = LWP::UserAgent->new(timeout => 15);

my $needle = 'example';
my $count  = 0;

my $response = $ua->get(
    'https://example.com/',
    ':content_cb' => sub {
        my ($chunk, $res) = @_;

        my $matches = () = $chunk =~ /\Q$needle\E/ig;
        $count += $matches;
    },
);

if ($response->is_success) {
    print "Occurrences counted: $count\n";
} else {
    die "Request failed: ", $response->status_line, "\n";
}
Important limitation: this simple counter can miss a match that spans two consecutive chunks. For accurate matching across chunk boundaries, retain a short overlap from the previous chunk or use an incremental parser appropriate to your content format.

Quick reference
Feature

Purpose

':content_cb' => sub { ... }

Process incoming response chunks

':content_file' => $filename

Save the response body to a file

':read_size_hint' => $bytes

Suggest the response chunk size

$ua->request($req, $callback, $size)

Stream response content with an explicit request

$req->content(sub { ... })

Generate outgoing request-body chunks

For additional details, see the LWP::UserAgent reference  and the current libwww-perl source documentation .
