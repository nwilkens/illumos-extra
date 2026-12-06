#!/usr/perl5/bin/perl
#
# This file and its contents are supplied under the terms of the
# Common Development and Distribution License ("CDDL"), version 1.0.
# You may only use this file in accordance with the terms of version
# 1.0 of the CDDL.
#
# A full copy of the text of the CDDL should have accompanied this
# source.  A copy of the CDDL is also available via the Internet at
# http://www.illumos.org/license/CDDL.
#

#
# Copyright 2026 Edgecast Cloud LLC.
#

#
# Read the target's "cc -E -dM" output for <signal.h> and print the perl
# config.sh signal settings in the order perl's Configure gives on illumos:
# indexed by signal number, gaps named NUMn, aliases last.  perl-cross's own
# list follows Linux and is not indexed by number.
#

use strict;
use warnings;

my %alias = map { $_ => 1 } qw(IOT CLD POLL);
my (%num, %same, $rtmax);

while (<STDIN>) {
	if (/^#define\s+SIG([A-Z0-9]+)\s+SIG([A-Z0-9]+)\s*$/) {
		$same{$1} = $2;
		next;
	}
	next unless /^#define\s+(_?)SIG([A-Z0-9]+)\s+(\d+)\s*$/;
	my ($rt, $name, $n) = ($1, $2, $3);
	if ($rt) {
		next unless $name eq 'RTMIN' || $name eq 'RTMAX';
		$rtmax = $n if $name eq 'RTMAX';
	}
	$num{$name} = $n;
}
die "no _SIGRTMAX in the input\n" unless defined $rtmax;
for my $s (keys %same) {
	$num{$s} = $num{$same{$s}} if defined $num{$same{$s}};
}

my (@name, @aliases);
$name[0] = 'ZERO';
for my $s (sort { $num{$a} <=> $num{$b} || $a cmp $b } keys %num) {
	my $n = $num{$s};
	next if $n > $rtmax;
	if ($alias{$s}) {
		push @aliases, $s;
	} else {
		die "two names for signal $n: $name[$n] $s\n" if defined $name[$n];
		$name[$n] = $s;
	}
}
for my $i (0 .. $rtmax) {
	$name[$i] //= "NUM$i";
}

my @names = (@name, @aliases);
my @nums = ((0 .. $rtmax), map { $num{$_} } @aliases);

print "sig_name='", join(' ', @names), " '\n";
print "sig_num='", join(' ', @nums), " '\n";
print "sig_name_init='", join(', ', map { "\"$_\"" } @names), ", 0'\n";
print "sig_num_init='", join(', ', @nums), ", 0'\n";
print "sig_size='", scalar(@names), "'\n";
print "sig_count='", $rtmax + 1, "'\n";
