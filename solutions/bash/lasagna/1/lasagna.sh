#!/usr/bin/env bash

#   $1  the actual number of minutes the lasagna has been in the oven.
#       Default: 0
#   $2  the number of layers in the lasagna.
#       Default: 1

# Task 1: define a variable for the expected oven time (in minutes)
#         and print it.

expected_time=40
echo "Expected minutes in oven: ${expected_time}"
# Task 2: store the actual oven time from the first argument in a variable
#         (using a default value if it is missing),
#         then print the remaining oven time.

time_in_oven=${1:-0}
remain_time=$((expected_time - time_in_oven))
echo "Remaining minutes in oven: ${remain_time}"
# Task 3: store the number of layers from the second argument in a variable
#         (using a default value if it is missing),
#         then print the preparation time.

layers=${2:-1}
preperation_time=$((layers * 2))
echo "Preparation time in minutes: ${preperation_time}"
# Task 4: print the total working time.
echo "Total time in minutes: $((preperation_time + time_in_oven))"
