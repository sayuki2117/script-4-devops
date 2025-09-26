#!/bin/bash
# Assigning arguments to variables
echo
if [ $# -ne 2 ]; then
    echo "Error: usage: $0 username 'Full Name'."
    exit 1
fi
echo "==============================================="
USERNAME=$1
FULLNAME=$2
HOME_DIR="/home/$USERNAME"
echo
echo "Creating a user with the following details:"
echo "Username: $USERNAME"
echo "Full Name: $FULLNAME"
echo "Home Directory: $HOME_DIR"
echo "==============================================="