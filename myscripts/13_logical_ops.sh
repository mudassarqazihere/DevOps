#!/bin/bash

# AND operator

read -p "What's your age? " age
read -p "What's your nationality? " country

if [[ $age -ge 18 ]] && [[ $country == "Pakistan" ]]
then
	echo "You are elegible for vote"
else
	echo "You are not eligible for vote"
fi

# OR operator
echo "Output of OR operator:"
if [[ $age -ge 18 ]] || [[ $country == "Pakistan" ]]
then
	echo "You are elegible for vote"
else
	echo "You are not eligible for vote"
fi

