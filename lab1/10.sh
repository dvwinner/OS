#!/bin/bash

man bash | tr -cs '[:alpha:]' '\n' | tr '[:upper:]' '[:lower:]' | grep -E '^[[:alpha:]]{4,}$' | sort | uniq -c | sort -nr | head -3
