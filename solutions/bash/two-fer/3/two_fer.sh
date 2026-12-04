#!/usr/bin/env bash

main() {
  # we use paramter expansion to set default value if $1 is empty
  echo "One for ${1:-you}, one for me."
}
main "$@"
