#!/bin/sh

# Exit unless tomorrow is the 1st of the month
[ "$(date -v+1d +"%d")" = "01" ] || exit 0

exec "$@"
