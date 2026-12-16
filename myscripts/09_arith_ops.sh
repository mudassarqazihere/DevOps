#!/bin/bash

# Using Let command
a=8
b=2

let mul=$a*$b
echo "Multiplication is: $mul"

let sum=$a+$b
echo "Sum is: $sum"

# Using double brackets
echo "Substraction is: $(($a-$b))"
