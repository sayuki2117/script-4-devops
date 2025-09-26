#!/bin/bash
# Looping through Arguments
echo "All arguments:"
echo "======================"
for arg in "$@"; do
  echo "> $arg"
done
echo "======================"