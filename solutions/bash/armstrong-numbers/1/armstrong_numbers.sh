#!/usr/bin/env bash

num="$1"
num_power=${#num}
total=0

for ((i = 0; i < num_power; i++)); do
  digit=${num:i:1}
  ((total += digit ** num_power))

done
if [[ $total -eq $num ]]; then echo "true"; else echo "false"; fi
