#!/bin/bash

# /dev/null is used when we dont want the output to be printed
# either on terminal or write in a file

ping -c 1 www.google.com &> /dev/null
date &> /dev/null
