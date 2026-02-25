#!/bin/bash

USER_FILE=".user"
USER_ID=""

# ---- 1. Read userId from .user file if exists ----
if [ -f "$USER_FILE" ]; then
    while IFS='=' read -r key value; do
        if [ "$key" = "userId" ]; then
            USER_ID="$value"
        fi
    done < "$USER_FILE"
fi

# ---- 2. If argument is passed, override ----
if [ ! -z "$1" ]; then
    USER_ID="$1"
fi

# ---- 3. If still empty, ask user ----
if [ -z "$USER_ID" ]; then
    read -p "Enter your email/userId: " USER_ID
fi

# ---- 4. Validate ----
if [ -z "$USER_ID" ]; then
    echo "userId cannot be empty."
    exit 1
fi

# ---- 5. Save in key=value format ----
echo "userId=$USER_ID" > "$USER_FILE"

echo
echo "Running lab for user: $USER_ID"
echo "--------------------------------"

# ---- 6. Run Maven Wrapper ----
./mvnw -q test -DuserId="$USER_ID"

if [ $? -eq 0 ]; then
    echo "--------------------------------"
    echo "Maven finished successfully"
else
    echo "--------------------------------"
    echo "Maven failed"
fi

echo
