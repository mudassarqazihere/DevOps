#!/bin/bash

# Script should only be execute with sudo/root access
if [[ "$UID" -ne 0 ]]
then
	echo "Please, login with Root User."
	exit 1
fi

# User should provide atleast 'one' argument as username or else guide him
if [[ $# -lt 1 ]]
then
	echo "Usage: ${0} USER_NAME [COMMENT]"
	echo "Create a user with USER_NAME and comments in COMMENT field."
	exit 1
fi

# Store 'first' argument as user name
USER_NAME="${1}"
echo "$USER_NAME"

# In case of more than one argument, store it as account comments
shift
COMMENT="${@}"
# echo "$COMMENT"

# Create a password
PASSWORD=$(date +%s%N)
# echo "$PASSWORD"

# Create a user
useradd -c "$COMMENT" -m $USER_NAME

# Check if the user successfully created or not
if [[ $? -ne 0 ]]
then
	echo "The account could not be created"
	exit 1
fi

# Set the password for user
echo $PASSWORD | passwd --stdin $USER_NAME

# Check if the password successfully set or not
if [[ $? -ne 0 ]]
then
	echo "Password could not be set"
	exit 1
fi

# Force password change on first login
passwd -e $USER_NAME    # -e means expire

# Display the username, password, and the hostname where it is created
echo "-------------------------"
echo "Username: $USER_NAME"
echo "-------------------------"
echo "Password: $PASSWORD"
echo "-------------------------"
echo "Host name: $(hostname)"
echo "-------------------------"
