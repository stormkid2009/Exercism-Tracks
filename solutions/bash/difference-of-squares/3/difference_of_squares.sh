#!/usr/bin/env bash

# calc the square of sum with function
square_of_sum() {
  local num=$1
  echo "$(((num * (num + 1) / 2) ** 2))"
}

# calc the sum of squares for given number
sum_of_squares() {
  local num=$1
  echo "$((num * (num + 1) * (2 * num + 1) / 6))"
}

# calc difference between square of sum and sum of squares of a given number

difference() {
  local num=$1
  echo "$(((num * (num + 1) * (num - 1) * (3 * num + 2)) / 12))"
}

case $1 in
square_of_sum) square_of_sum "$2" ;;
sum_of_squares) sum_of_squares "$2" ;;
difference) difference "$2" ;;
esac
