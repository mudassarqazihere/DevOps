#!/bin/bash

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
