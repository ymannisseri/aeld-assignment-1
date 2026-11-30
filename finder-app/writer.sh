#!/bin/sh

# check if both arguments are present
#if [ ! -n "$1" ] || [ ! -n "$2" ]; then
if [ "$#" -lt 2 ];then
  echo "Usage $0 <path to file> <string to write>"
  exit 1
fi

writefile=$1
writestr=$2

#create directory if needed
mkdir -p "$(dirname "$writefile")"

#create or overwrite the file $writefile with content $writestr
if ! echo "$writestr" > "$writefile"; then
  echo "Could not create the file $writefile"
  exit 1
fi
