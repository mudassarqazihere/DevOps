#!/bin/bash

FILE="/home/mudassar/DevOps/myscripts/names.txt"

for name in $(cat $FILE)
do
	echo "Name is: $name"
done
