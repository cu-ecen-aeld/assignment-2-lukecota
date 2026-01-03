#!/bin/bash

# Searches recursively through all files in SEARCH_DIRECTORY for the string in
# SEARCH_TERM.
#
# Outputs the number of files searched and the number of lines found in all the
# files that have a line that contains SEARCH_TERM

HELP="Usage:
        finder.sh SEARCH_DIRECTORY SEARCH_TERM"

if [[ $# -lt 2 ]]
then
    echo "Error: Not enough arguments"
    echo "$HELP"
    exit 1
fi

filesdir="$1"
searchstr="$2"

if [ ! -d "$filesdir" ]
then
    echo "Error: $filesdir not found"
    exit 1
fi

file_list=$(find "$filesdir" -name "*")

num_files=$((0))
num_found=$((0))
for elem in $file_list
do
    if [ -f $elem ]
    then
        num_files=$((num_files+1))
        found_words=$(grep $searchstr $elem | wc -l)
        num_found=$(($num_found+found_words))
    fi
done

echo "The number of files are $num_files and the number of matching lines are $num_found"


