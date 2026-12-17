#!/bin/bash

# Using Let command
a=8
b=2

(( mul = a * b ))
echo "Multiplication is: $mul"

(( sum =  a+ b ))
echo "Sum is: $sum"

# Using double brackets
echo "Subtraction is: $((a-b))"
