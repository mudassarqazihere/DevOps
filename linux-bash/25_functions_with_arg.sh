#!/bin/bash

UserLogin() {
	echo "User logged in as: $1"
	echo "date: $2"
	echo "Department: $3"
}

UserLogin Mudassar "$(date '+%F %T')" IT
UserLogin Alex "$(date '+%F %T')" Finance
