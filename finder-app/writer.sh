#!/bin/bash

# Creates a file with path PATH_TO_FILE (or overwrites the file if it already
# exists) with the contents STR_TO_BE_WRITTEN

HELP="Usage:
        writer.sh PATH_TO_FILE STR_TO_BE_WRITTEN
        
        PATH_TO_FILE should be the full path (including the file name) to the
        file in which STR_TO_BE_WRITTEN will be written"

if [[ $# -lt 2 ]]
then
    echo "Error: Not enough arguments"
    echo "$HELP"
    exit 1
fi

writefile="$1"
writestr="$2"

if [ -d "$writefile" ]
then
    echo "$writefile is a directory"
    exit 1
fi

dir_name=$(dirname "$writefile")
if [ ! -d $(dirname "$writefile") ]
then
    mkdir -p "$dir_name"
fi

echo "$writestr" > "$writefile"
