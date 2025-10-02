#!/bin/bash
source ./validate.sh
source ./generate_names.sh
absolute_path="$1"
num_subfolders="$2"
folder_letters="$3"
num_files=$4
file_letters="${5%%.*}"
file_extension="${5##*.}"
file_size_kb=${6%kb}

current_date=$(date +%d%m%y)
initial_number_fileletter=${#file_letters}
initial_number_folderletter=${#folder_letters}


mkdir "$absolute_path" 2>/dev/null
validation "$absolute_path" "$num_subfolders" "$folder_letters" "$num_files" "$file_letters" "$file_extension" "$file_size_kb"

log_file="$absolute_path/creation_log.txt"
touch "$log_file"

declare -A folder_names
declare -A file_names

create_folders_files

for folder_name in "${!folder_names[@]}"; do
		folder_path="$absolute_path/${folder_name}_${current_date}"

    # Create the folder
    mkdir -p "$folder_path"

    # Log folder creation
    echo "Created folder: $folder_path" >> "$log_file"
    echo "Creation date: $(date)" >> "$log_file"

    for file_name in "${!file_names[@]}"; do
        file_path="$folder_path/${file_name}_${current_date}.${file_extension}"
				# Check available space
        available_space=$(df / -BG | awk 'NR==2 {gsub(/G/, "", $4); print $4}')
        if [ "$available_space" -lt 1 ]; then 
            echo "Stopping script: Less than 1GB of free space available."
            exit 0
        fi

        # Create the file with the specified size
        dd if=/dev/zero of="$file_path" bs=1000 count="$file_size_kb" status=none

        # Log file creation
        echo "Created file: $file_path" >> "$log_file"
        echo "Creation date: $(date)" >> "$log_file"
        echo "File size: ${file_size_kb}KB" >> "$log_file"

            done
done

echo "Script completed successfully."

