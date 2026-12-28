#!/bin/bash

# Loop to check if the user add arguments
if [[ $# -eq 0 ]]
then
	echo "No argument provided: Provide atleast 1."
	exit 1
fi

# To access the arguments
echo "First argument is: $1"
echo "Second argument is: $2"

# To access all arguments
echo "All arguments are: $*"

# To access numbers of arguments
echo "Number of arguments are: $#"

# For loop to access arguments
for filename in "$@"
do
	echo "Moving files... $filename"
done
