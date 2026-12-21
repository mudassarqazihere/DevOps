#!/bin/bash

# Check if the user is root or not

if [[ $UID -eq 0 ]]
then
	echo "User is ROOT"
else
	echo "User is not ROOT"
fi
