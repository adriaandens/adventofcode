use v5.40;
use POSIX qw(floor);

#my $input = '[9] [*9] [/2] [1->9] [oct] [bksp]';
my $input = '[9] [bksp] [oct] [1->9] [4] [/3] [*7] [*9] [0->7]';
my @ops = split / /, $input;
my %unique_numbers = ();

my @queue = ('0');
while(@queue) {
	my $cur_val = shift @queue;
	next if defined($unique_numbers{$cur_val}); # already been here
	$unique_numbers{$cur_val} = 1; # now we've started here :D

	foreach my $op (@ops) {
		my $new_val = perform_op($cur_val, $op);
		if(length($new_val) <= 4) {
			push @queue, $new_val;
		} # otherwise we've gone too far...
	}
}
my $sum = 0;
map { $sum += $_ } keys(%unique_numbers);
say "Solution: $sum";

sub perform_op {
	my ($val, $op) = @_;
	if($op =~ /bksp/ && length($val) == 1) { # only one digit
		$val = '0';
	} elsif($op =~ /bksp/) {
		$val =~ s/\d$//;
	} elsif($op =~ /oct/) {
		$val = sprintf('%o', $val);
	} elsif($op =~ /\-\>/) {
		my ($a, $b) = $op =~ /(\d)\-\>(\d)/;
		$val =~ s/$a/$b/ge;
	} elsif($op =~ /\/(\d)/) {
		$val = POSIX::floor($val / $1);
	} elsif($op =~ /\*(\d)/) {
		$val *= $1;
	} elsif($op =~ /^\[(\d)\]$/) {
		if($val eq '0') {
			$val = $1
		} else {
			$val .= $1;
		}
	} else {
		say "wat: " . $op
	}
	return $val;
}
