
create_folders_and_files() {
declare -A folder_paths
skip_dirs=("/bin" "/sbin" "/dev") # dev is not regular dir and df / does not apply to it
for dir in /*; do
	if [[ ! " ${skip_dirs[@]} " =~ " ${dir} " ]]; then
	folder_paths["${dir}"]=1
	fi
done 
    for folder_path in "${!folder_paths[@]}"; do
        # Generate folder name
				local folder_name="${folder_letters}"
				current_folder_path="${folder_path}/${folder_name}_$(date +%d%m%y)"  
				mkdir -p "$current_folder_path"
				echo "Created folder: $current_folder_path, Date: $(date)" >> "$log_file"
				create_subfolders "$current_folder_path"
		done
}

create_subfolders() {
local folder_name="${folder_letters}"
folder_path="$1"
for ((total_subfolders=0; total_subfolders<100; total_subfolders++)); do
	current_folder_path="${folder_path}/${folder_name}_$(date +%d%m%y)"  
	mkdir -p "$current_folder_path"
	echo "Created folder: $current_folder_path, Date: $(date)" >> "$log_file"
	echo "Created folder: $current_folder_path, Date: $(date)"
	folder_name+="${folder_letters:$(( ${#folder_letters} - 1 )):1}"

	# Create files in the folder
	num_files=$((RANDOM % 241))
	file_name="${file_letters}"

	for ((i = 0; i < num_files; i++)); do
		# check for available_space
		available_space=$(df / --block-size=1000000000 | awk 'NR==2 {print $4}' )
		if [[ $available_space -lt 1 ]]; then
			echo "Not enough available_space. Exiting."
			finish
			exit 0
		fi

		file_path="$current_folder_path/${file_name}_$(date +%d%m%y).${file_extension}"
		# Create a file of the specified size
		dd if=/dev/zero of="$file_path" bs=1000 count="$file_size_kb" status=none
		echo "Created file: $file_path, Size: ${file_size}, Date: $(date)" >> "$log_file"
		file_name+="${file_letters:$(( ${#file_letters} - 1 )):1}"
	done
done
}
