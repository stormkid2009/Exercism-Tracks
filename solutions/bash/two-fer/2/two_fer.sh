#!/usr/bin/env bash

main() {
  test -z "$1" && echo "One for you, one for me." || echo "One for $1, one for me."
}
main "$@"
