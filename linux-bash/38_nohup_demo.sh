#!/bin/bash

for i in 1 2 3 4 5
do
	echo "Number is $i"
	sleep 5s
done

# For string
for name in Mudassar Nadeem Qazi
do
	echo "Name is $name"
done

# Using wildcard
for i in {1..3}
do
	echo "Number is $i"
done
