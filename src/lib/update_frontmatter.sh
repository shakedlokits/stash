update_frontmatter() {
	local content="$1"
	local apple_notes_id="$2"
	local apple_notes_folder="${3:-}"

	echo "---"
	# Preserve other frontmatter fields, excluding id and folder (we'll add them back)
	printf "$(echo "$content" | pcregrep -M -o1 '^---\s*([\s\S]*?)\s*^---\n?' | grep -v 'apple_notes_id' | grep -v 'apple_notes_folder')\n" | grep .
	echo "apple_notes_id: $apple_notes_id"
	if [ -n "$apple_notes_folder" ]; then
		echo "apple_notes_folder: $apple_notes_folder"
	fi
	echo "---"
	echo ""
	echo "$(echo "$content")" | pcregrep -M -v '^---\s*([\s\S]*?)\s*^---\n?'
}
