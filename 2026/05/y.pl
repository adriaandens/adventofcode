use v5.40;
use POSIX qw(floor);

#my $input = '[9] [*9] [/2] [1->9] [oct] [bksp]';
my $input = '[9] [bksp] [oct] [1->9] [4] [/3] [*7] [*9] [0->7]';
my @ops = split / /, $input;
my %unique_numbers = ();

go('0', 0);
my $sum = 0;
map { $sum += $_ } keys(%unique_numbers);
say "Solution: $sum";

# Voor deel 2 is de truc dat het niet uitmaakt welke knopjes we al hebben ingedrukt,
# als je op een getal komen die we al hebben gehad, zijn alle paden van daar uit
# vertrekkend hetzelfde als eerder.
# Stop conditie van onze recursie wordt dan het aantal cijfers in het getal, want 
# dat worden nul operaties en dus stop je met de recursie als je in die situatie 
# terecht komt.
sub go {
	my $cur_val = shift;
	my $depth = shift;
	return if defined($unique_numbers{$cur_val}); # already been here
	$unique_numbers{$cur_val} = 1; # now we've started here :D

	foreach my $op (@ops) {
		say "\t" x $depth . $op;
		my $new_val = perform_op($cur_val, $op);
		if(length($new_val) <= 4) {
			say "\t" x ($depth+1) . $new_val;
			go($new_val, $depth + 1);
		} # otherwise we've gone too far...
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
