#!/bin/bash

# Assignment 1 - Description
#
# Write a shell script finder-app/writer.sh as described below
# - Accepts the following arguments: the first argument is a full path to a file (including filename) on the filesystem, referred to below as writefile; the second argument is a text string which will be written within this file, referred to below as writestr
# - Exits with value 1 error and print statements if any of the arguments above were not specified
# - Creates a new file with name and path writefile with content writestr, overwriting any existing file and creating the path if it doesn’t exist. Exits with value 1 and error print statement if the file could not be created.

writefile=$1
writestr=$2

if [[ -n "${writefile}" && -n "${writestr}" ]]; then

	file_dir="$(dirname "${writefile}")"

	# Case in which the folder does not exist
	if [[ ! -d "${file_dir}" ]]; then 
		mkdir -p "${file_dir}"
		if [[ "$?" -ne 0 ]]; then
			echo "Error: the folder "${file_dir}" could not be created!"
			exit 1
		fi
	fi

	# Case in which the folder exists but the file does not
	if [[ ! -e "${writefile}" ]]; then 
		touch "${writefile}"
		if [[ "$?" -ne 0 ]]; then
			echo "Error: the file "${writefile}" could not be created!"
			exit 1
		fi
	fi

	# Case in which the file already existed or has been created successfully
	echo "${writestr}" > "${writefile}"
	exit 0

else
	echo "Error: not all input arguments have been provided!"
	exit 1

fi
