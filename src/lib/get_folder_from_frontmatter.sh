get_folder_from_frontmatter() {
	local content="$1"

	# Extract frontmatter and parse apple_notes_folder field
	folder=$(echo "$content" | sed -n '/^---$/,/^---$/p' | sed '1d;$d' | pcregrep -o1 '^apple_notes_folder\:\s*(.+)\s*$')

	# Verify folder was found and return accordingly
	if [ -z "$folder" ]; then
		return 1
	else
		echo "$folder"
		return 0
	fi
}
