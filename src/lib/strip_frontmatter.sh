strip_frontmatter() {
	# Print the body only: drop the leading frontmatter block when the file
	# starts with "---" and has a closing "---", plus the blank line(s) right
	# after it. Files with no frontmatter, or an unclosed opening "---", are
	# printed unchanged (so a horizontal rule in the body is never touched).
	awk '
		{ lines[NR] = $0 }
		END {
			if (NR >= 2 && lines[1] == "---") {
				close_at = 0
				for (i = 2; i <= NR; i++) {
					if (lines[i] == "---") { close_at = i; break }
				}
				if (close_at > 0) {
					i = close_at + 1
					while (i <= NR && lines[i] ~ /^[[:space:]]*$/) i++
					for (; i <= NR; i++) print lines[i]
					exit
				}
			}
			for (i = 1; i <= NR; i++) print lines[i]
		}
	'
}
