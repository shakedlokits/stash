get_id_from_frontmatter() {
	local content="$1"

	# Parse apple_notes_id from the leading frontmatter block only
	id=$(printf '%s\n' "$content" | extract_frontmatter | sed '1d;$d' | sed -n 's/^apple_notes_id:[[:space:]]*//p' | head -1)

	# Verify id was found and return accordingly
	if [ -z "$id" ]; then
		return 1
	else
		echo "$id"
		return 0
	fi
}
