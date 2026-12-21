#!/bin/bash

# Script should only be execute with sudo/root access
if [[ "$UID" -ne 0 ]]
then
	echo "Please, login with Root User."
	exit 1
fi

# User should provide atleast 'one' argument as username or else guide him

