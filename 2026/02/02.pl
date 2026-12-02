#!/usr/bin/env perl

#
# Copyright (C) 2026 Joelle Maslak
# All Rights Reserved - See License
#

use lib '.';

use JTM::Boilerplate 'script';
use List::Util qw(sum);

MAIN: {
    my $input = "";
    my (@colors) = split //, "roygbv";

    while ( <<>> ) {
        chomp;
        next if /^$/;
        $input .= $_;
    }

    my $index = 0;
    for my $c (split //, $input) {
        $index++;
        while ($colors[$index % scalar(@colors)] ne $c) {
            $index++;
        }
    }

    say "Part 1: $index";

    my (%sortkeys) = (
        r => 0,
        o => 5,
        y => 4,
        g => 3,
        b => 2,
        v => 1,
    );

    my $prog = join '', (sort { $sortkeys{$a} <=> $sortkeys{$b} } (split //, $input));
    $index = 0;
    for my $c (split //, $prog) {
        $index++;
        while ($colors[$index % scalar(@colors)] ne $c) {
            $index++;
        }
    }

    say "Part 2: $index";
}
