update_frontmatter() {
	local content="$1"
	local apple_notes_id="$2"
	local fm body

	# Keep the existing leading frontmatter's other keys (minus any old id)
	fm=$(printf '%s\n' "$content" | extract_frontmatter | sed '1d;$d' | grep -v '^apple_notes_id:' || true)
	# Body = everything after the leading frontmatter block (leading blank lines dropped)
	body=$(printf '%s\n' "$content" | strip_frontmatter | sed '/./,$!d')

	echo "---"
	if [ -n "$fm" ]; then
		printf '%s\n' "$fm"
	fi
	echo "apple_notes_id: $apple_notes_id"
	echo "---"
	echo ""
	printf '%s\n' "$body"
}
