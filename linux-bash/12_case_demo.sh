#!/bin/bash

echo "Provide an option"
echo "Press a for date"
echo "Press b for scripts"
echo "Press c for current location"

read choice

case $choice in
	a) date;;
	b) ls;;
	c) pwd;;
	*) echo "Provide valid value from options"
esac

# For multiple commands in a single case

case $choice in
	a)
		echo "Today's date is:"
		date
		;;
	b) ls;;
esac

