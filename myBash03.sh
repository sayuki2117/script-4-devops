#!/bin/bash
echo "==========Starting user onboarding script.=========="
echo

# Validate arguments
if [ $# -ne 2 ]; then
    echo "Error: Usage: $0 username 'full name'"
    exit 1
fi

# Assign arguments to variables
USERNAME=$1
FULLNAME=$2
HOME_DIR="/home/$USERNAME"
PROJECT_DIR="$HOME_DIR/projects"
PASSWORD="Welcome$(date +%d%m)"  # Dynamic password with year

# Create user and set up
echo "Onboarding $USERNAME ($FULLNAME)..."
sudo useradd -m -c "$FULLNAME" -s /bin/bash "$USERNAME"
echo "$USERNAME:$PASSWORD" | sudo chpasswd
sudo usermod -aG sudo "$USERNAME"
sudo mkdir -p "$PROJECT_DIR"
sudo chown "$USERNAME:$USERNAME" "$PROJECT_DIR"
sudo chmod 775 "$PROJECT_DIR"
echo "Welcome, $FULLNAME! Project dir: $PROJECT_DIR" | sudo tee -a "$HOME_DIR/.bashrc"

# Feedback
echo "$FULLNAME welcome, this is your username: $USERNAME"
echo "This is your temporary password: $PASSWORD (change it after first login)"
echo "Your home directory is: $HOME_DIR"
echo "Your project directory is: $PROJECT_DIR"
echo "==========User onboarding completed.=========="
