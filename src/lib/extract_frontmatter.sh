extract_frontmatter() {
	# Print the YAML frontmatter block (with its --- delimiters) only when the
	# file starts with a "---" line and has a closing "---" line. A file with
	# no frontmatter, or an unclosed "---" at the top, yields nothing — a
	# horizontal rule later in the body is never mistaken for frontmatter.
	awk '
		{ lines[NR] = $0 }
		END {
			if (NR >= 2 && lines[1] == "---") {
				for (i = 2; i <= NR; i++) {
					if (lines[i] == "---") {
						for (j = 1; j <= i; j++) print lines[j]
						exit
					}
				}
			}
		}
	'
}
