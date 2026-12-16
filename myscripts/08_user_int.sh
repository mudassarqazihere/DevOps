#!/bin/bash

# Taking input from user
echo "What is your name? "
read name
echo "Your name is: $name"

# Another method
read -p "What is your last name? " LastName
echo "Your last name is: $LastName"

echo "Your fullname is: $name $LastName"
