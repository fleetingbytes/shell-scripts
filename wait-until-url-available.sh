#!/usr/bin/env sh

url="$1"

for delay in 5 5 5 10 10 10 15 30 30; do
    sleep "$delay"
    if fetch -o /dev/null "$url" 2>/dev/null; then
        exit 0
    fi
done

exit 1
