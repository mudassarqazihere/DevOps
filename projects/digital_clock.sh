#!/bin/bash

# Script for digital clock that prints real time
# Everytime a script runs

# Color specified
Green=$'\e[1;32m'

while true
do
	clear
	echo "$Green $(date +%T)"
	sleep 1s
done
