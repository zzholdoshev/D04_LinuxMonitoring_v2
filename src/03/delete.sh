# Function to delete files based on a log file
delete_by_log() {
    local log_file="$1"
        while IFS= read -r line; do
            # Extract the filename from the line
						filename=$(echo "$line" | grep -oP '(/[^ ]+)' | sed 's/.$//')
						rm -rf "$filename"
            echo "processing $filename"
        done < "$log_file"
}

delete_by_date() {
	local start_time="$1"
	local end_time="$2"
		local regex='^[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}$'
		if [[ "$start_time" =~ $regex && "$end_time" =~ $regex ]]; then
    find / -newermt "$start_time" ! -newermt "$end_time" -exec rm -rf {} +
    echo "Deleted files created between $start_time and $end_time."
		else
			echo "The given dates are not in the correct format"
		fi
}


# Function to delete files by name mask
delete_by_name_mask() {
	 	regex_mask="^[a-zA-Z]+_(0[1-9]|[1-2][0-9]|3[0-1])(0[1-9]|1[0-2])[0-9]{2}"
    local path="$1"
		if [[ $path =~ $regex_mask ]]; then
			local regex_chars="*${path%%_*}*"
			local regex_date="${path##*_}*"
    	find / -name "$regex_chars\_$regex_date" -exec rm -rf {} + 
    	echo "Deleted files matching the name mask: $path"
		else
			echo "name format is incorrect"
		fi
}

