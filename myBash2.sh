#!/bin/bash
# Assigning Arguments to Variables

echo "======== Assigning Argument To Variables ========="
echo
if [ $# -ne 2 ]; then
    echo "Error: Usage: $0 username 'full name'"
    exit1
fi

USERNAME=$1
FULLNAME=$2
HOME_DIR="/home/$
