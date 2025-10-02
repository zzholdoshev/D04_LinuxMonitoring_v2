# Validate parameters
validate() {
folder_letters=$1
file_letters=$2
file_extension=$3
file_size=$4

if [ "$#" -ne 4 ]; then
    echo "Usage: $0 <folder_letters> <file_letters> <file_size>"
    exit 1
fi
if [[ ! "$folder_letters" =~ ^[a-zA-Z] || ! "$file_letters" =~ ^[a-zA-Z] || ! "$file_extension" =~ [a-zA-Z] || ${#folder_letters} -gt 7 || ${#file_letters} -gt 7 || ${#file_extension} -gt 3 ]]; then
	echo "Invalid arguments"
	exit 1
fi

# Validate file size (in MB)
if [[ ! "$file_size" =~ ^[0-9]+(Mb)?$ || ${file_size%Mb} -gt 100 ]]; then
    echo "Invalid file size. Ensure it is a number (up to 100MB) followed by 'Mb'."
    exit 1
fi
}
