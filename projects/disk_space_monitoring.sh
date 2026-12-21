#!/bin/bash

# Script for monitoring free filesystem utilization

# File Utilization
FU=$(df -hP | awk '$6 == "/mnt/c" || $1 == "C:\\" {print $5}' | tr -d %)

if [[ $FU -ge 80 ]]
then
	echo "Needs attention: Space is low"
else
	echo "Everything is good" 
	echo "Current Utilization: $FU%"
fi
