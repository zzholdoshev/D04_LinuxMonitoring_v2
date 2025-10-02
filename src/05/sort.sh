sort() {
case "$mode" in
    1)
			  awk '{print $0 | "sort -k 9"}' ../04/*.log 

        ;;
    2)
				 awk '{print $1 | "sort -u"}' ../04/*.log
        ;;
    3)
        awk '$9 ~ /^4|5/ {print $0}' ../04/*.log
        ;;
    4)
        awk '$9 ~ /^4|5/ {print $1 | "sort -u"}' ../04/*.log 
        ;;
    *)
        echo "Invalid parameter. Please use 1, 2, 3, or 4."
        exit 1
        ;;
esac
}





