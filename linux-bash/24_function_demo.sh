#!/bin/bash

# To make function
function WelcomeNote {
	echo "Welcome here"
	echo "Mudassar"
}

# To call function
WelcomeNote

# Second way to make function
WelcomeNote() {
	echo "User logged in successfully"
}

WelcomeNote
