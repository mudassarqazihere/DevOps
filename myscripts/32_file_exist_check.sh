#!/bin/bash

FILEPATH="/home/mudassar/DevOps/myscripts/test.csv"

if [[ -f $FILEPATH ]]
then
	echo "File exists"
else
	echo "File doesn't exit"
	exit 1
fi
