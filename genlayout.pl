#!/usr/bin/perl

binmode(STDOUT, ':utf8');

my %keys;

while (<>) {
	if (/^#define XK_(\S+)\s+0x(\S+?)\s/) {
		$keys{$1} = chr(hex($2));
	}
}

for (`xmodmap -pke`) {
	if (/^keycode +(\d+) += +(\S+) ?(\S+)*/) {
		print "$1\t$keys{$2}\t$keys{$3}\n";
	}
}
