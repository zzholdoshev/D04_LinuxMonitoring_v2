# Create folders and files
create_folders_files() {
for ((w=${#file_letters}; w<4; w++)); do
	file_letters+="${file_letters:$(($w - 1)):1}"
done
for ((i=${#folder_letters}; i<4; i++)); do
	folder_letters+="${folder_letters:$(($i - 1)):1}"
done
	if [ $(( 249 - ${#folder_letters} )) -lt $num_subfolders ]; then
		echo "cannot generate "$num_subfolders" folders. The task prohibits permutations"
		exit 0
	fi
	if [ $(( (( 248 - ${#file_extension} )) - ${#file_letters} )) -lt $num_files ]; then
		echo "cannot generate "$num_files" files. The task prohibits permutations"
		exit 0
	fi

while [ ${#folder_names[@]} -lt "$num_subfolders" ]; do
			folder_names["${folder_letters}"]=1
			folder_letters+="${folder_letters:$(( ${#folder_letters} - 1 )):1}"
done


while [ ${#file_names[@]} -lt "$num_files" ]; do
		file_names["${file_letters}"]=1
		file_letters+="${file_letters:$(( ${#file_letters} - 1 )):1}"
done
}
