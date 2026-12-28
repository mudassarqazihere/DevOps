#!/bin/bash

FILEPATH=/home/mudassar/DevOps/myscripts/test33script.sh

if [[ -f $FILEPATH ]]
then
	echo "File exists"
else
	echo "File doesn't exist: Creating now...."
	touch $FILEPATH
fi
