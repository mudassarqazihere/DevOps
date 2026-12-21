#!/bin/bash

# Using continue statement in loop
# Print only odd number

for i in 1 2 3 4 5 6 7 8 9 10
do
	let r=$((i%2))
	if [[ $r -eq 0 ]]
	then
		continue
	fi
	echo "Odd Number is: $i"
done

echo "--------------------------"

# Print only even number
for i in 1 2 3 4 5 6 7 8 9 10
do
	let r=$((i%2))
	if [[ $r -eq 1 ]]
	then
		continue
	fi
	echo "Even Number is: $i"
done	
