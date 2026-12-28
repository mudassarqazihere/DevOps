#!/bin/bash

a=5

until [[ $a -eq 1 ]]
do
	echo "Value of a is: $a"
	let a--
done
