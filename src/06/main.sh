#!/bin/bash
file_logs="$(find ../04/* -type f -name "*.log")"
if [[ -z $file_logs ]]; then 
	echo "File logs are not found"
	exit 0
fi
goaccess ../04/*.log --log-format=COMBINED -a -o index.html

