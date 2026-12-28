#!/bin/bash

read -rp "Which website you want to check? " website

ping -c 1 "$website"

if [[ $? -eq 0 ]]
then
	echo "Successfully connected to: $website"
else
	echo "Unable to connect with: $website"
fi
