#let kw = 10em
#let kh = 7em
#let cs = kh/3
#let sp = 0.7em
#set page(width: auto, height: auto, margin: 2em)
#set text(size: 11pt, font: "Liberation Serif")
#set align(horizon)
#set par(leading: 0.3em, spacing: sp)
#import "@preview/chomp:0.1.0": truncate-to-fit

#set grid(
	align: (x, y) => (
		if x == 0 { center }
		else { left }
	),
	stroke: (x, y) => {
		if y == 0 { (bottom: luma(85%)) }
		if x == 0 { (right: luma(85%)) }
	},
	inset: 0.2em
)

#let b = yaml("configdata.yml").at("bindings.default").default.normal

#let desc(c) = {
	c = c.replace("<", "")
	let d = b.at( c, default: b.pairs() . filter(((k, v)) => k.at(0) == c) . map(a => a.join(": ")) . join("\n", default: "") )
	d = d.replace(regex("cmd-set-text (-[a-z]+ )?"), "")
	d = truncate-to-fit(height: kh/2.5, d)
	return d
}

#let key(c1, c2) = box(
	width: kw,
	height: kh,
	stroke: luma(75%),
	radius: 1em,
	fill: luma(95%),
	grid(
		columns: (1fr, 3fr),
		rows: 1fr,
		text(size: cs, c2), desc(c2),
		text(size: cs, c1), desc(c1)
	)
)

#let row = 0
#for line in read("keys.tsv").split("\n").slice(0, -1) {
	let parts = line.split("\t")
	let (i, c1, c2) = (int(parts.at(0)), parts.at(1), parts.at(2, default: ""))
	if i in (10, 24, 38, 52) {
		parbreak()
		h(row*cs)
		row += 1
	}
	if i in range(10, 22) + range(24, 36) + range(38, 49) + range(52, 62) {
		key(c1, c2)
		h(sp)
	}
}
