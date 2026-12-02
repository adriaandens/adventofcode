use v5.44;

my @str = qw/r o y g b v/;
my %rel_pos = (r => 0, o => 1, y => 2, g => 3, b => 4, v => 5);
while(<DATA>) {
	chomp;
	my @moves = split //, $_;
	my $moves_left = scalar(@moves);
	my %remaining = ();
	foreach(@str) { $remaining{$_} = 0 }
	foreach(@moves) {
		$remaining{$_}++;
	}

	my $pos = 0;

	while($moves_left) {
		my $a = $str[$pos % scalar(@str)];
		say "i'm at pos $pos, so that means i'm at " . $a;
		# find best move:
		my @possible_moves = ();
		foreach my $possible_move (@str) {
			if($rel_pos{$a} < $rel_pos{$possible_move}) {
				$possible_moves[$rel_pos{$possible_move} - $rel_pos{$a}] = $possible_move;
			} elsif($rel_pos{$a} > $rel_pos{$possible_move}) {
				$possible_moves[scalar(@str) - $rel_pos{$a} + $rel_pos{$possible_move}] = $possible_move;
			} elsif($rel_pos{$a} == $rel_pos{$possible_move}) {
				$possible_moves[scalar(@str)] = $possible_move;
			}
		}
		my @rpm = reverse @possible_moves;
		pop @rpm;
		say "Possible moves: @rpm";
		foreach my $i (0..$#str) {
			say $i;
			if($remaining{$rpm[$i]}) {
				say "we can take $rpm[$i]";
				$remaining{$rpm[$i]}--;
				$pos += scalar(@str) - $i;
				last;
			} else {
				say "there are no $rpm[$i] left";
			}
		}

		$moves_left--;
	}

	say "Solution: $pos";
}

__DATA__
rybryb
vrvbvg
groovyyoyo
roygbvroygbvroygbv
ogogbrrrbgovgrorgbvvgrrgvbbgggrrgvorrvorvvgoggrbbovgrgvobgboooovbvrgoogvbbvgrrrrbovoorgbovrbvvrbvrorbboovbgrggogrbovbgvrrrrobvovvrvgrvvgbgbggggvbgvbrggoorbvrbvrvgrvoggvbggorbbgroborvrovrvvorvrgogvorgobgggoogggvggrorvbgrvrorgggbvvgbrvbbgoorbvrovvorrorboboooggooovvorborggbboobrroobvbbvvorgggrogrorgovbvbvvroborbrboororbvrgoborvgovorrgvvvgororrbrovbbrvvrbrgoggvvrvvbrbrggrrgvvobggrggvgrororoggbvrbororvgvvovvvvvrrrgvovbvrgbgrggvovogbvgvgrbrorbgogrorrgvbggbgrvgbrgggobggrggrrrgvbobvvrgobgvgobbgrgrrbvbovrorbbvbobvvoboogovvgrobbborovogbggobvrvvgrvogooorrbvrgrorrbvgbgvvbrbrrrrvgvbbovvrbborrrbgrgovrggrvovrvrggvoovboovbvvrbvgrgggovvogrborrvogogbooggvrbbrrovgvgrgogrgbbrvrrrovgvobbvrorrgrvrrovvrvvogbgbgvbroovogobgvrgoggggrbrgrbovobvvgvgborvovbvbbbvoroboobgogorrrbvrvgrvgrvvgvogvogvrgvvgrrorvogvgvgrggrrggvrvvvrvggrrborgrogoroorgrborbooggbrvoorobbvboogrvrvbvobogobbvvgorrvgvvogboroovrbogrvovroggbrbbooroovggvvgroorvgrgboogogorobrggvbgvbvoorbbrvrbvrvgvgrbgvbbovbgvggbrogvgbgbrbovorgvggggrgvvvvrrvroovgvvoogorrgoovoroorrrboogvrobvggorvogrggogoovorvvbbvgrvgrbbrovoororrvvbobvgbvgoogogorbbobgvbbb
