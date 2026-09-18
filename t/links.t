use strict;
use warnings;
use Test::More;
use File::Find;
use File::Basename qw(dirname);
use File::Spec;
my @files;
find({ no_chdir => 1, wanted => sub {
    $File::Find::prune = 1 if -d $_ && /(?:^|\/)\.git\z/;
    push @files, $File::Find::name if /\.md\z/ && -f $_;
}}, '.');
for my $file (@files) {
    open my $fh, '<', $file or die $!;
    my $text = do { local $/; <$fh> };
    close $fh;
    while ($text =~ /\[[^\]]*\]\(([^)]+)\)/g) {
        my $link = $1;
        next if $link =~ m{\A(?:https?://|mailto:|#)};
        $link =~ s/#.*//;
        ok(-e File::Spec->catfile(dirname($file), $link), "$file -> $link");
    }
}
done_testing;
