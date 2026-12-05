use v5.40;
use POSIX qw(floor);

#my $input = '[9] [*9] [/2] [1->9] [oct] [bksp]';
my $input = '[9] [bksp] [oct] [1->9] [4] [/3] [*7] [*9] [0->7]';
my @ops = split / /, $input;
my %unique_numbers = ('0' => 1);
my $max_presses = 3;

go('0', 0);
my $sum = 0;
map { $sum += $_ } keys(%unique_numbers);
say "Solution: $sum";

sub go {
	my $cur_val = shift;
	my $depth = shift;
	return if $depth == $max_presses;

	foreach my $op (@ops) {
		say "\t" x $depth . $op;
		my $new_val = perform_op($cur_val, $op);
		say "\t" x ($depth+1) . $new_val;
		$unique_numbers{$new_val} = 1;
		go($new_val, $depth + 1);
	}
}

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
