#!/bin/bash

# Adds hosts from an Ansible hosts.ini file to ~/.ssh/known_hosts
# Usage ./extract-ips.sh <file path>
# E.g. ./extract-ips.sh ansible/inventory/hosts.ini 

# Check if a file path is provided
if [ -z "$1" ]; then
  echo "Error: Please provide a file path as an argument."
  exit 1
fi

# Store the input file path in a variable
input_file=$1

# Store the output file path in a variable
output_file=~/.ssh/known_hosts

# Clear the output file
> $output_file

# Extract unique IP addresses and add them to known_hosts
grep -Eo '([0-9]{1,3}\.){3}[0-9]{1,3}' $input_file | sort -u | while read -r ip; do
  echo "Adding $ip to $output_file"
  ssh-keyscan -H $ip >> $output_file
done
