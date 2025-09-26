# What Are Command Line Arguments in Bash Scripting?

## Definition: Command line arguments are values or parameters provided to a Bash script when it is executed from the terminal. These arguments are accessible within the script as special variables, enabling the script to process different inputs without hardcoding.
## Purpose: They make scripts flexible, allowing you to tailor behavior (e.g., creating different users) without modifying the script’s code each time.
# How They 
### When you run a script (e.g., ./script.sh arg1 arg2), Bash assigns each argument to a positional variable (e.g., $1 for the first, $2 for the second), which the script can then use.
