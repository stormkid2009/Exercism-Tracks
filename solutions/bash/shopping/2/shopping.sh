#!/usr/bin/env bash
# shellcheck disable=SC2034

shopping_list_file=$1

# Task 1: print the first line of "$shopping_list_file".
head -n 1 "$shopping_list_file"
# Task 2: print a blank line, then count the lines in "$shopping_list_file".
echo -e "\n$(wc -l "$shopping_list_file")"
# Task 3: print a blank line, then use echo to print the buttermilk substitution.
echo -e "\nThe substitution for buttermilk is    $(sed -n 's/.*buttermilk: *//p' "$shopping_list_file")"

# Preserve the four spaces before "regular milk" shown in the instructions.
