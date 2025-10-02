# validate.sh

validation() {
absolute_path=$1
num_subfolders=$2
folder_letters=$3
num_files=$4
file_letters=$5
file_extension=$6
file_size_kb=$7
# Check if the correct number of parameters is provided
if [ "$#" -ne 7 ]; then
    echo "Usage: $0 <absolute_path> <num_subfolders> <folder_letters> <num_files> <file_letters.extension> <file_size_kb>"
    exit 1
fi

if [ ! -d "$absolute_path" ]; then
    echo "Error: The specified path does not exist."
    exit 1
fi

if  [[ ! "$num_subfolders" =~ ^[0-9]+$ || ! "$num_files" =~ ^[0-9]+$ || ! "$file_size_kb" =~ ^[0-9]+$ ]]; then
    echo "Error: Number of subfolders, files, and file size must be integers."
    exit 1
fi

if [[ ! "$folder_letters" =~ ^[a-zA-Z]{1,7}$ || ! "$file_letters" =~ ^[a-zA-Z]{1,7}$ || ! "$file_extension" =~ [a-zA-Z]{1,3}$ ]]; then
    echo "Invalid parameters. Ensure folder letters are 1-7 and file letters are 1-7 with extension of 1-3 characters."
    exit 1
fi

if [ "$file_size_kb" -gt 100 ]; then
    echo "Error: File size must not exceed 100 KB."
    exit 1
fi
}
