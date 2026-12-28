#!/bin/bash

# Generating a random number btw 1 to 6

no=$(( RANDOM % 6 + 1 ))
echo "Number is: $no"
