#!/bin/bash
source ./validate.sh
source ./create.sh
SECONDS=0

start_time=$(date)
folder_letters="$1"
file_letters="${2%%.*}"
file_extension="${2##*.}"
file_size="$3"
log_file="./creation_log.txt"
file_size_kb="${file_size%Mb}"
file_size_kb=$((file_size_kb * 1000 ))

# ensure we have 5-letter names
for ((w=${#folder_letters}; w<5; w++)); do
	folder_letters+="${folder_letters:$(($w - 1)):1}"
done
for ((w=${#file_letters}; w<5; w++)); do
	file_letters+="${file_letters:$(($w - 1)):1}"
done

finish() {
end_time=$(date)
echo "Script started at: $start_time" >> "$log_file"
echo "Script ended at: $end_time" >> "$log_file"
echo "Total running time: $SECONDS seconds" >> "$log_file"

# Display timing information
echo "Script started at: $start_time"
echo "Script ended at: $end_time"
echo "Total running time: "$SECONDS" seconds"
}

validate "$folder_letters" "$file_letters" "$file_extension" "$file_size"
create_folders_and_files
finish
# Log end time and total running time

