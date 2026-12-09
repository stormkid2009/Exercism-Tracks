#!/usr/bin/env bash

score=$1
mode=$2
name=$3
allergens=(eggs peanuts shellfish strawberries tomatoes chocolate pollen cats)

allergy_list=()

main() {

  case "$mode" in

  list)
    for ((i = 0; i < ${#allergens[@]}; i++)); do
      value=$((2 ** i))
      if ((score & value)); then
        allergy_list+=("${allergens[i]}")
      fi
    done
    echo "${allergy_list[@]}"
    ;;
  allergic_to)
    value=0
    for ((i = 0; i < ${#allergens[@]}; i++)); do
      if [[ "${allergens[i]}" == "$name" ]]; then
        value=$((2 ** i))
      fi
    done
    if ((score & value)); then echo "true"; else echo "false"; fi
    ;;

  esac

}

# call main with all of the positional arguments
main "$@"
