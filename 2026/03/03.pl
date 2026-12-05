#!/usr/bin/env perl

#
# Copyright (C) 2026 Joelle Maslak
# All Rights Reserved - See License
#

use lib '.';

use JTM::Boilerplate 'script';
use Table;

MAIN: {
    my $t = Table->new();
    $t->read(*STDIN);

    my $cnt = 0;
    for my $upper (0..($t->col_count()-2)) {
        for my $left (0..($t->col_count()-2)) {
            if ($t->get_xy($upper, $left) ne '#') { next }
            for my $right (($left+1)..($t->col_count()-1)) {
                if ($t->get_xy($upper, $right) ne '#') { next }
                for my $lower (($upper+1)..($t->row_count()-1)) {
                    if (($lower - $upper) != ($right - $left)) { next }
                    if ($t->get_xy($lower, $left) ne '#') { next }
                    if ($t->get_xy($lower, $right) ne '#') { next }
                    $cnt++;
                }
            }
        }
    }
    say "Part 1: $cnt";

    $cnt = 0;
    my (@trees) = $t->find('#');
    my %u;

    for my $start (@trees) {
        for my $row (0..($t->row_count -1)) {
            for my $col (0..($t->col_count-1)) {
                if ($start->row() == $row and $start->col == $col) { next }
                if ($t->get_xy($row, $col) ne '#') { next }
                
                my $rowdist = $row - $start->row();
                my $coldist = $col - $start->col();
                if ($rowdist == 0 and $coldist == 0) { next; }

                my $crow = $start->row() - $coldist;
                my $ccol = $start->col() + $rowdist;

                my $drow = $crow + $rowdist;
                my $dcol = $ccol + $coldist;

                if ($crow < 0 or $drow < 0 or $ccol < 0 or $dcol < 0) { next }

                my $maxcol = $t->col_count() - 1;
                my $maxrow = $t->row_count() - 1;
                if ($crow > $maxrow or $drow > $maxrow or $ccol > $maxcol or $dcol > $maxcol) { next }

                if ($t->get_xy($crow, $ccol) ne '#') { next }
                if ($t->get_xy($drow, $dcol) ne '#') { next }

                my $key = join ":", (sort ( $start->row().",".$start->col(), "$row,$col", "$crow,$ccol", "$drow,$dcol"));
                if (exists $u{$key}) { next }
                $u{$key} = 1;

                $cnt++;
            }
        }
    }
    say "Part 2: $cnt";
}

