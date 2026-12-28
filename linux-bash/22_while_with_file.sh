#!/bin/bash

while read var
do
	echo "User from file is: $var"
done < names.txt
