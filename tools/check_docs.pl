use strict;
use warnings;
use File::Find;

my @files;
find({
    wanted => sub {
        push @files, $File::Find::name if -f $_ && /\.(?:md|yml|yaml)\z/i;
    },
    no_chdir => 1,
}, '.');

my @errors;
for my $file (@files) {
    open my $fh, '<:encoding(UTF-8)', $file
        or push(@errors, "Cannot open $file: $!"), next;
    my $content = do { local $/; <$fh> };
    close $fh;

    push @errors, "$file contains a tab character" if $content =~ /\t/;
    push @errors, "$file contains trailing whitespace" if $content =~ /[ \t]+$/m;
    push @errors, "$file does not end with newline" if $content !~ /\n\z/;
    push @errors, "$file contains a forbidden attribution term"
        if $content =~ /\b(?:Codex|assistant|generated|created by|authored by)\b/i;
    push @errors, "$file appears to contain an API key"
        if $content =~ /\bsk-[A-Za-z0-9_-]{20,}\b/;
}

if (@errors) {
    print "Docs check failed:\n";
    print " - $_\n" for @errors;
    exit 1;
}

print "Docs check OK: " . scalar(@files) . " file(s).\n";
exit 0;
