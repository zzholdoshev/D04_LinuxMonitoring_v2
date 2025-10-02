#!/bin/bash
source ./delete.sh

# Check if the correct number of arguments is provided
if [[ $# -ne 1 ]]; then
    echo "Usage: $0 <method> [additional parameters]"
    echo "Methods:"
    echo "1 - Delete by log file"
    echo "2 - Delete by creation date (format: 'YYYY-MM-DD HH:MM')"
    echo "3 - Delete by name mask (e.g., 'file_696969.tmp')"
    exit 1
fi

# Get the method from the first argument
method="$1"
case "$method" in
    1)
				read logfile
        if [[ ! -f "$logfile" ]]; then
            echo "Invalid input: no such file"
        fi
        delete_by_log "$logfile"
        ;;
    2)
				read start
				read end
        if [[ -z "$start"  || -z "$end" ]]; then
            echo "Please provide start and end times."
				else
        delete_by_date "$start" "$end"
				fi
        ;;
    3)
				read name
        if [[ -z "$name" ]]; then
            echo "Please provide a name mask as the second argument."
				else
        delete_by_name_mask "$name"
				fi
        ;;
    *)
        echo "Invalid method. Please use 1, 2, or 3."
        exit 1
        ;;
esac

