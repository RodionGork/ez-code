sub readinput {
    open(my $f, '<', $_[0]) or return '';
    undef $/;
    <$f>;
}
sub autorun {
    eval($_[0]);
    exit(0) unless $@;
    say "Error: $@";
    exit(1);
}
my $res = main(\@ARGV, 'pl');
if ($res) {
    open(my $f, '>', $outfile) or die 'failed to open output file';
    print $f $res;
}
