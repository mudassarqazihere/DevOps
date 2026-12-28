#!/bin/bash

# Taking input from user
echo "What is your name? "
read -r name
echo "Your name is: $name"

# Another method
read -rp "What is your last name? " LastName
echo "Your last name is: $LastName"

echo "Your fullname is: $name $LastName"
