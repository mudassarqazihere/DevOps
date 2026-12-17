#!/bin/bash

while IFS="," read id name age
do
	# echo "Id is: $id"
          echo "Name is: $name"
	# echo "Age is: $age"
done < test.csv

# Another method
# To remove first row of a file
cat test.csv | awk 'NR!=1 {print}' | while IFS="," read id name age
do
	#echo "Id id: $id"
	#echo "Name is: $name"
	echo "Age is: $age"
done
