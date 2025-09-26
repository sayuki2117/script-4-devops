# Validating The Number of Arguments
echo "------------------------------"
echo "==============================="

if [ $# -ne 2 ]; then
    echo "Error: Provide exactly 2 argument. Usage: $0 username 'Full Name' "
    exit1

fi
echo "username: $1"
echo "Full Name: $2"

