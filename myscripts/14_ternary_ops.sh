#!/bin/bash

# AND/OR operator
# cond1 && cond2 || cond3

age=16 

[[ $age -ge 18 ]] && echo "You are an Adult" || echo "You are Minor"
