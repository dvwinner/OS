#!/bin/bash

s=""

while true
do
    read x
    if [[ "$x" = "q" ]]; then
        break
    fi
    s="$s$x"
done

echo "$s"
