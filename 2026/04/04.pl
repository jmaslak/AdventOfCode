#!/usr/bin/env perl

#
# Copyright (C) 2026 Joelle Maslak
# All Rights Reserved - See License
#

use lib '.';

use JTM::Boilerplate 'script';
use Table;

my (@colors) = ('r', 'o', 'y', 'g', 'b', 'v');

MAIN: {
    my $t = Table->new();
    my $part1 = 0;
    my $part2line = "";
    for my $line (<<>>) {
        chomp $line;
        if ($line eq "") { next }
        $part2line .= $line;

        $part1 += shortest_instructions($line);
    }
    say "Part 1: $part1";
    say "Part 2: " . shortest_instructions($part2line);
}

sub shortest_instructions($output) {
    my $len = length($output);

    my $shortest = $len;
    # for (my $i=$len-1; $i>0; $i--) {
    for (my $i=1; $i<$len; $i++) {
        my $text = $output;

        my $cmd = substr($output, 0, $i);

        for (my $j=0; $j<$i; $j++) {
            if (substr($text, $j, 1) eq '?') {
                my $k = $j + length($cmd);
                while ($k < $len) {
                    if (substr($text, $k, 1) ne '?') {
                        substr($cmd, $j, 1) = substr($text, $k, 1);
                    }
                    $k += length($cmd);
                }
            }
        }

        while (length($cmd) < $len) {
            $cmd = $cmd . $cmd;
        }
        $cmd = substr($cmd, 0, $len);
        my $flag = 1;
        for (my $j=0; $j<$len; $j++) {
            my $a = substr($cmd, $j, 1);
            my $b = substr($output, $j, 1);
            if ($b ne '?' and $a ne $b) {
                $flag = 0;
                last;
            }
        }

        if ($flag) {
            $shortest = $i;
            last;
        }
    }

    return $shortest;
}
