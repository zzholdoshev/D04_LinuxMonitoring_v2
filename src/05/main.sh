#!/bin/bash
source ./sort.sh

if [[ $# != 1 || $1 =~ [^1-4] ]]; then
    echo "Usage: $0 <1|2|3|4>"
    exit 1
fi
mode="$1"
sort 
