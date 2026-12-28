#!/bin/bash

# Example of break statement in a loop
# Confirm number 7 is present or not
no=7

for i in 2 3 4 7 9 12 26 19 
do
	#Break the loop is no is found
	if [[ $no -eq $i ]]
	then
		echo "$no is found..."
		break
	fi
	echo "Number is: $i"
done

