#!/bin/bash

#Array

myArray=( 2 5 Mudassar "Computer Sceince" 10 )

# Return a specific value by its index
echo "Value in 3rd index is: ${myArray[3]}"

# Return whole array with values
echo "The values of array are: ${myArray[*]}"

# To find lenth of an array
echo "The lenth of array is: ${#myArray[*]}"

# To find range of values, index (2-4)
echo "The value of index 2-4 is: ${myArray[*]:2:2}"

# Updating array with new values
myArray+=( 22 Qazi "Hello Buddy!" 3.14 )
echo "The new values of array are: ${myArray[*]}"
