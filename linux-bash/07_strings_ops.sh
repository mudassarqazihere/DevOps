#!/bin/bash

myVar="Hello, my name is Mudassar Qazi!"

myVarLength=${#myVar}

echo "Length of myVar is: $myVarLength"

# For UpperCase
echo "Upper case is: ${myVar^^}"

# For LowerCase
echo "Lower case is: ${myVar,,}"

# To replace a string
newVar=${myVar/Hello/Hi}
echo "New var is: $newVar"

# To slice a string
echo "After slice a string: ${myVar:18:8}"
