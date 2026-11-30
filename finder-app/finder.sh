#!/bin/sh

# check if both arguments are present
#if [ ! -n "$1" ] || [ ! -n "$2" ]; then
if [ "$#" -lt 2 ];then
  echo "Usage $0 <path to dir> <string to search>"
  exit 1
fi

# check if first argument is path to a directory
if [ ! -d "${1}" ]; then
  echo "First argument is not a directory or it does not exist"
  exit 1
fi

filesdir=$1
searchstr=$2

# find number of files in the given directory recursively
fileCount=$(find $filesdir -type f | wc -l)

#search the directory for the given keyword
matchingLineCount=$(grep -ro $searchstr $filesdir | wc -l)

# print search result
echo "The number of files are $fileCount and the number of matching lines are $matchingLineCount"
