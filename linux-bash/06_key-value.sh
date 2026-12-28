#!/bin/bash

# Assignin and retreive key pair values
declare -A myArray
myArray=( [name]=Mudassar [age]=23 [city]=Abbottabad )

echo "Name is: ${myArray[name]}"
echo "Age is: ${myArray[age]}"
echo "City is: ${myArray[city]}"
