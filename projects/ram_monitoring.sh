#!/bin/bash

# Script to check free RAM space

FREE_SPACE=$(free -mt | grep "Total" | awk '{print $4}')

# Threshold
TH=2000

if [[ $FREE_SPACE -lt $TH ]]
then
	echo "WARNING: Ram is runing low"
else
	echo "Ram is Sufficient: $FREE_SPACE MB's"
fi
