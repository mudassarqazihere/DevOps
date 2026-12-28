#!/bin/bash

read -rp "Enter your score: " score

if [[ $score -ge 80 ]]
then
	echo "1st Devision"
elif [[ $score -ge 65 ]]
then
	echo "2nd Division"
elif [[ $score -ge 50 ]]
then
	echo "3rd Division"
else
	echo "You are FAIL"
fi

