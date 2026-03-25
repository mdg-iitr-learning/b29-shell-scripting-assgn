#!/bin/bash
echo -n "Enter password: "
read password

if [[ -z "$password" ]]; then
    echo "enter a password."
    exit 0
fi

len=$(echo -n "$password" | wc -m)

echo "$password" | grep -q "[0-9]"
has_digit=$?


echo "$password" | grep -q "[!@#$%^&*]"
has_special=$?


if [[ $len -ge 8 ]] && [[ $has_digit -eq 0 ]] && [[ $has_special -eq 0 ]]; then
    echo "Strong"
else
    echo "Weak. Pwd shud have min 8 chars, alphabets, numbers and special characters."
fi
