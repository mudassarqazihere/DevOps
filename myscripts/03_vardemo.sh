#!/bin/bash

# Script to show how to use variables.

name="Mudassar"
age=23
echo "My name is $name and age is $age"

# Changing variable to check the results.

name="Qazi"
echo "My name is $name"

# Variable to store the output of command.
HOSTNAME=$(hostname)
echo "Name of machine is $HOSTNAME"

