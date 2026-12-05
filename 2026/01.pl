#!/usr/bin/env -S perl -nl
#
# Read through a list new-line delimited list of ids
# and record all instances ids to hash.
# Multply the three most common ids at end,
# taking advantage of Perl's type conversion.

use v5.12; use warnings;
use List::Util qw( reduce );

our %id unless scalar keys %id > 0;

$id{$_}++;

END {
    say "Most common:" .
    reduce {
        $a * $b 
    }( sort {
        $id{$b} <=> $id{$a}
    } keys %id)[0..2];

    say "Least common:" .
    reduce {
        $a * $b 
    }( sort {
        $id{$b} <=> $id{$a}
    } keys %id)[-3..-1];
}
