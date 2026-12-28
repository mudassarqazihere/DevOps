#!/bin/bash

# AND operator

read -rp "What's your age? " age
read -rp "What's your nationality? " country

if [[ $age -ge 18 ]] && [[ ${country,,} == "pakistan" ]]
then
	echo "You are eligible for vote"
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

