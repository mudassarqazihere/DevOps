#!/bin/bash

myArray=(Lisa Hooper Alex Mudassar)
length=${#myArray[*]}

for (( i=o;i<$length;i++ ))
do
	echo "Name of User is: ${myArray[$i]}"
done
