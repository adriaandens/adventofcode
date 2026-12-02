use v5.44;

my @str = qw/r o y g b v/;
my %rel_pos = (r => 0, o => 1, y => 2, g => 3, b => 4, v => 5);
while(<DATA>) {
	chomp;
	my @moves = split //, $_;
	say "@moves";

	my $pos = 0;
	my $distance = 0;

	foreach my $m (@moves) {
		my $a = $str[$pos % scalar(@str)];
		say "i'm at pos $pos, so that means i'm at " . $a;
		say "i need to go to $m";
		if($rel_pos{$a} < $rel_pos{$m}) {
			say "i can just move " . ($rel_pos{$m} - $rel_pos{$a});
			$pos += $rel_pos{$m} - $rel_pos{$a};
		} elsif($rel_pos{$a} > $rel_pos{$m}) {
			$pos += scalar(@str) - $rel_pos{$a}; # we loop to the next r
			$pos += $rel_pos{$m};
		} elsif($rel_pos{$a} == $rel_pos{$m}) {
			$pos += scalar(@str);
		}
	}


	say "Solution: $pos";
}

__DATA__
obbvb
roygbv
vbgyor
vvvvvv
ogogbrrrbgovgrorgbvvgrrgvbbgggrrgvorrvorvvgoggrbbovgrgvobgboooovbvrgoogvbbvgrrrrbovoorgbovrbvvrbvrorbboovbgrggogrbovbgvrrrrobvovvrvgrvvgbgbggggvbgvbrggoorbvrbvrvgrvoggvbggorbbgroborvrovrvvorvrgogvorgobgggoogggvggrorvbgrvrorgggbvvgbrvbbgoorbvrovvorrorboboooggooovvorborggbboobrroobvbbvvorgggrogrorgovbvbvvroborbrboororbvrgoborvgovorrgvvvgororrbrovbbrvvrbrgoggvvrvvbrbrggrrgvvobggrggvgrororoggbvrbororvgvvovvvvvrrrgvovbvrgbgrggvovogbvgvgrbrorbgogrorrgvbggbgrvgbrgggobggrggrrrgvbobvvrgobgvgobbgrgrrbvbovrorbbvbobvvoboogovvgrobbborovogbggobvrvvgrvogooorrbvrgrorrbvgbgvvbrbrrrrvgvbbovvrbborrrbgrgovrggrvovrvrggvoovboovbvvrbvgrgggovvogrborrvogogbooggvrbbrrovgvgrgogrgbbrvrrrovgvobbvrorrgrvrrovvrvvogbgbgvbroovogobgvrgoggggrbrgrbovobvvgvgborvovbvbbbvoroboobgogorrrbvrvgrvgrvvgvogvogvrgvvgrrorvogvgvgrggrrggvrvvvrvggrrborgrogoroorgrborbooggbrvoorobbvboogrvrvbvobogobbvvgorrvgvvogboroovrbogrvovroggbrbbooroovggvvgroorvgrgboogogorobrggvbgvbvoorbbrvrbvrvgvgrbgvbbovbgvggbrogvgbgbrbovorgvggggrgvvvvrrvroovgvvoogorrgoovoroorrrboogvrobvggorvogrggogoovorvvbbvgrvgrbbrovoororrvvbobvgbvgoogogorbbobgvbbb
