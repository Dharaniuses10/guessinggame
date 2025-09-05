#!/bin/bash
#
# guessinggame.sh - Ask user to guess how many files are in current directory

count_files() {
    ls -1A 2>/dev/null | wc -l
}

TARGET=$(count_files)

validate_integer() {
    [[ "$1" =~ ^[0-9]+$ ]]
}

prompt_guess() {
    local guess
    while true; do
        read -p "How many files are in the current directory? " guess
        if ! validate_integer "$guess"; then
            echo "Please enter a non-negative integer."
            continue
        fi
        if (( guess < TARGET )); then
            echo "Too low — try again."
        elif (( guess > TARGET )); then
            echo "Too high — try again."
        else
            echo "Congratulations — you guessed correctly!"
            break
        fi
    done
}

prompt_guess
