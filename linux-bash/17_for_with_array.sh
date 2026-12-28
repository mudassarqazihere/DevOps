#!/bin/bash

myArray=(Lisa Hooper Alex Mudassar)
length=${#myArray[*]}

for (( i=0;i<$length;i++ ))
do
	echo "Name of User is: ${myArray[$i]}"
done
