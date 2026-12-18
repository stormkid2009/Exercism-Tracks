#!/usr/bin/env bash

# calc the square of sum with function
square_of_sum() {
  local num=$1
  local square
  square=$(((num * (num + 1) / 2) ** 2))
  echo "$square"
}

# calc the sum of squares for given number
sum_of_squares() {
  local num=$1
  local sum=0
  for ((i = 1; i <= num; i++)); do
    sum=$((sum + i ** 2))
  done
  echo "$sum"
}

# calc difference between square of sum and sum of squares of a given number

difference() {
  local result
  square=$(square_of_sum "$1")
  sum=$(sum_of_squares "$1")
  result=$((square - sum))
  echo "$result"
}

case $1 in
square_of_sum) square_of_sum "$2" ;;
sum_of_squares) sum_of_squares "$2" ;;
difference) difference "$2" ;;
esac
