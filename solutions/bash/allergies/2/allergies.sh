#!/usr/bin/env bash

score=$1
mode=$2
item=$3

# start new iteration
declare -a items=(
  "eggs"
  "peanuts"
  "shellfish"
  "strawberries"
  "tomatoes"
  "chocolate"
  "pollen"
  "cats"
)

declare -A -i item_bit=(
  [eggs]=1
  [peanuts]=2
  [shellfish]=4
  [strawberries]=8
  [tomatoes]=16
  [chocolate]=32
  [pollen]=64
  [cats]=128
)
# function to check if item provided is allergic to or not
func_allergic_to() {
  local -i score="$1"
  local item="$2"
  ((item_bit["${item}"] & score))
}

# function to list all allergies
list_allergies() {
  local -i score="$1"
  local -a allergies=()
  for item in "${items[@]}"; do
    if func_allergic_to "${score}" "${item}"; then
      allergies+=("${item}")
    fi
  done
  echo "${allergies[*]}"
}

main() {
  case "$mode" in

  list)
    list_allergies "${score}"
    ;;
  allergic_to)
    if func_allergic_to "${score}" "${item}"; then
      echo "true"
    else
      echo "false"
    fi

    ;;

  esac

}

# call list_allergies with all of the positional arguments
main "$@"
