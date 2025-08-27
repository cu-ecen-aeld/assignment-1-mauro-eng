#!/bin/bash

# Assignment 1 - Description:
#  
# Write a shell script finder-app/finder.sh as described below:
# -  Accepts the following runtime arguments: the first argument is a path to a directory on the filesystem, referred to below as filesdir; the second argument is a text string which will be searched within these files, referred to below as searchstr
# -  Exits with return value 1 error and print statements if any of the parameters above were not specified
# -  Exits with return value 1 error and print statements if filesdir does not represent a directory on the filesystem
# -  Prints a message "The number of files are X and the number of matching lines are Y" where X is the number of files in the directory and all subdirectories and Y is the number of matching lines found in respective files, where a matching line refers to a line which contains searchstr (and may also contain additional content).

filesdir=$1
searchstr=$2

if [[ -n ${filesdir} && -n ${searchstr} ]]; then
	# The runtime arguments are not empty

	if [[ -d ${filesdir} ]]; then
		# filesdir is a directory in the filesystem
		
		Y="$(grep -r "${searchstr}" "${filesdir}" | wc -l)"
		X="$(grep -rl "${searchstr}" "${filesdir}" | uniq | wc -l)"
		echo "The number of files are $X and the number of matching lines are $Y"
		exit 0

   	else
      		echo "Error: the directory ${filesdir} does not exist!"
      		exit 1

   	fi

else
   	echo "Error: Not all runtime arguments have been provided!"
   	exit 1

fi
