#!/usr/bin/env perl

#
# Copyright (C) 2026 Joelle Maslak
# All Rights Reserved - See License
#

use lib '.';

use JTM::Boilerplate 'script';
use List::Util qw(sum);

no warnings 'recursion';

MAIN: {
    while (my $line = <<>>) {
        chomp $line;
        my %valid = ();
        if ($line eq "") { next }
        $line =~ s/[\[\]]//g;
        for my $v (split(/\s+/, $line)) {
            $valid{$v} = 1;
        }
        my $cmds = init_commands(\%valid);
        say "Part 1: " . run_commands($cmds);
        say "Part 2: " . run_commands($cmds, 4);
    }
}

my %NUMS;

sub init_commands($valid) {
    my %cmds;

    for my $i (0..9) {
        $cmds{"$i"} = sub($x) { return ("$x" . $i) };
        $cmds{"*" . $i} = sub($x) { return ($x ? $x * $i : 0) };
        if ($i > 0) { $cmds{"/".$i} = sub($x) { return int($x ? $x / $i : 0) } };
        for my $j (0..9) {
            if ($i == $j) { next; }
            $cmds{$i."->".$j} = sub($x) { if (!$x) { $x = 0 }; $x =~ s/${i}/$j/g; return int($x) }
        }
    }
    $cmds{"oct"} = sub($x) { return ($x ? sprintf("%o", $x) : 0) };

    $cmds{"bksp"} = sub($x) {
        if (length($x) <= 1) { return 0 }
        return substr($x, 0, length($x) - 1)
    };

    say "FOO " . ($cmds{oct}(""));
    my (@keys) = keys %cmds;
    for my $k (@keys) {
        if (!exists($valid->{$k})) { delete $cmds{$k} }
    }

    return \%cmds;
}

sub run_commands($cmds, $maxlen = undef, $round = 0, $start = "", $accum = {}) {
    if (defined($maxlen) and exists $accum->{$start}) { return }
    if (defined($maxlen) and length($start) > $maxlen) { return }

    if ($start ne "") { $accum->{int($start)} = 1 }
    if (!defined($maxlen) and ($round == 3)) { return }

    for my $cmd (keys %$cmds) {
        my $next = int($cmds->{$cmd}($start));
        run_commands($cmds, $maxlen, $round+1, $next, $accum);
    }

    if ($round == 0) {
        return sum(map {int} keys(%$accum));
    }
    return 0;
}

