use v5.40;

my %nodes = (); # id -> [neighbour, neighbour, ...]
#my @edges = ();

while(<DATA>) {
	my ($node, $neighbourstring) = /^(\d+)\-(.*)$/;
	my @neighbours = split /,/, $neighbourstring;

	# Elke edge/vertice is in twee richtingen dus we moeten alles in 2 nodes updaten
	
	foreach(@neighbours) {
		if(defined($nodes{$_})) {
			push @{$nodes{$_}}, $node;
		} else {
			$nodes{$_} = [$node];
		}
	}
	# Maak de nieuwe node aan
	if(defined($nodes{$node})) {
		push @{$nodes{$node}}, @neighbours;
	} else {
		$nodes{$node} = \@neighbours;
	}
}

# Print all nodes with their neighbours
foreach(keys(%nodes)) {
	say "$_: @{$nodes{$_}}";
}

# Find the corners: (only have two neighbours)
my @corners = grep { @{$nodes{$_}} == 2 } keys %nodes;
say "Corners: @corners";

# Now we need to find the path between these
my $og_c = shift @corners;
my @paths = ();
foreach my $c (@corners) { # three remaining
	my @path = get_path($og_c, $c);
	push @paths, \@path;
}

foreach my $p (@paths) {
	my $l = scalar(@$p);
	say "path has length $l";
	my $middle = int($l / 2);
	say "we need item with index $middle";
	say $p->[$middle];
}

sub get_path {
	my ($s, $d) = @_;
	say "path from $s to $d";
	# bfs: afstand is overal 1 dus geen dijkstra ofzo nodig + met bfs hebben we ook meteen het minimum aantal stappen (tov dfs)
	my @queue = ([$s]); # we beginnen bij s
	my $found = 0;
	while(@queue && !$found) {
		my $q = shift @queue;
		my $last_item = $q->[scalar(@$q)-1];
		my $prev_item = scalar(@$q) > 1 ? $q->[scalar(@$q)-2] : -1; # path not long enough
		# neem de buren van last item die niet prev item zijn (== we gaan niet terug)
		my @neigh_without_prev = grep { $prev_item != $_ } @{$nodes{$last_item}};
		foreach my $new_n (@neigh_without_prev) {
			my @a = ();
			foreach(@$q) { push @a, $_ }
			push @a, $new_n;
			push @queue, \@a;
		}

		if(grep { $_ == $d } @neigh_without_prev) { # Found it!
			say "found $d: @$q $d";
			$found = 1;
			return (@$q, $d);
		}
	}
}


__DATA__
7-8
6-9,8
1-4,6
5-7,6,2
9-2,4
3-1
8-3
