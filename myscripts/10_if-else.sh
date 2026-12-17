#!/bin/bash

read -rp "Enter your score: " score

if [[ $score -gt 74 ]]
then
	echo "You are PASS"
else
	echo "You are FAIL"
fi

